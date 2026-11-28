import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'floating_frame.dart';

/// Small always-on-top timer window for the laptop version.
///
/// Uses video Picture-in-Picture, which works in Safari and Chrome: the
/// timer is drawn on a hidden canvas, the canvas is streamed into a hidden
/// video, and that video is shown in the system's floating PiP window.
/// The PiP play/pause button pauses and resumes the focus session.
///
/// A tiny Web Worker sends a tick every second. Worker timers keep running
/// when the Mempeng window is in the background (while you work in other
/// apps), unlike page timers which browsers slow down.
class FloatingTimer {
  FloatingFrame? Function()? frameSource;
  void Function()? onTick;
  void Function(bool paused)? onPauseToggle;

  static const _w = 480;
  static const _h = 270;

  web.HTMLCanvasElement? _canvas;
  web.HTMLVideoElement? _video;
  web.Worker? _worker;

  bool get supported {
    try {
      return web.document.pictureInPictureEnabled;
    } catch (_) {
      return false;
    }
  }

  bool get isOpen {
    final v = _video;
    return v != null && web.document.pictureInPictureElement == v;
  }

  /// Sets up the hidden canvas, video and worker. Safe to call repeatedly.
  void prepare() {
    if (_video != null) return;
    final canvas = web.HTMLCanvasElement()
      ..width = _w
      ..height = _h;
    _canvas = canvas;
    _draw(frameSource?.call() ?? const FloatingFrame(time: '25:00'));

    final video = web.HTMLVideoElement()
      ..muted = true
      ..autoplay = true
      ..playsInline = true
      ..srcObject = canvas.captureStream();
    video.style
      ..position = 'fixed'
      ..left = '0'
      ..bottom = '0'
      ..width = '2px'
      ..height = '2px'
      ..opacity = '0.01'
      ..pointerEvents = 'none';
    web.document.body?.append(video);
    _video = video;
    video.play();

    video.addEventListener(
      'pause',
      ((web.Event _) {
        if (isOpen) onPauseToggle?.call(true);
      }).toJS,
    );
    video.addEventListener(
      'play',
      ((web.Event _) {
        if (isOpen) onPauseToggle?.call(false);
      }).toJS,
    );
    video.addEventListener(
      'leavepictureinpicture',
      ((web.Event _) {
        if (video.paused) video.play();
      }).toJS,
    );

    final blob = web.Blob(
      ['setInterval(function(){postMessage(0)},1000);'.toJS].toJS,
      web.BlobPropertyBag(type: 'text/javascript'),
    );
    final worker = web.Worker(web.URL.createObjectURL(blob).toJS);
    worker.onmessage = ((web.MessageEvent _) => _tick()).toJS;
    _worker = worker;
  }

  void _tick() {
    onTick?.call();
    final f = frameSource?.call();
    if (f == null) return;
    _draw(f);
    final v = _video;
    // Resumed from inside the app: let the PiP picture move again.
    if (v != null && !f.paused && v.paused) v.play();
  }

  /// Must be called from a click (browsers only open PiP on a user action).
  Future<bool> open() async {
    prepare();
    final f = frameSource?.call();
    if (f != null) _draw(f);
    try {
      await _video!.requestPictureInPicture().toDart;
      return true;
    } catch (_) {
      return false;
    }
  }

  void close() {
    if (isOpen) web.document.exitPictureInPicture();
  }

  void _draw(FloatingFrame f) {
    final c = _canvas;
    if (c == null) return;
    final ctx = c.getContext('2d') as web.CanvasRenderingContext2D;
    final bg = f.light ? '#FFFFFF' : '#000000';
    final fg = f.light ? '#000000' : '#FFFFFF';
    ctx
      ..fillStyle = bg.toJS
      ..fillRect(0, 0, _w, _h)
      ..textAlign = 'center'
      ..textBaseline = 'middle'
      ..fillStyle = (f.paused ? '#8A8A8A' : fg).toJS
      ..font = '200 150px -apple-system, "SF Pro Display", "Helvetica Neue", Roboto, sans-serif'
      ..fillText(f.time, _w / 2, _h / 2 - 8);
    ctx
      ..fillStyle = '#8A8A8A'.toJS
      ..font = '400 24px -apple-system, "Helvetica Neue", Roboto, sans-serif';
    if (f.status != null) ctx.fillText(f.status!, _w / 2, 34);
    if (f.label != null) {
      var label = f.label!;
      if (label.length > 34) label = '${label.substring(0, 33)}…';
      ctx.fillText(label, _w / 2, _h - 34);
    }
  }

  void dispose() {
    _worker?.terminate();
  }
}
