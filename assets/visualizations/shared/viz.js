(function () {
  var NS = 'http://www.w3.org/2000/svg';

  function svgEl(name, attrs, cls) {
    var el = document.createElementNS(NS, name);
    attrs = attrs || {};
    for (var key in attrs) {
      if (Object.prototype.hasOwnProperty.call(attrs, key)) {
        el.setAttribute(key, String(attrs[key]));
      }
    }
    if (cls) el.setAttribute('class', cls);
    return el;
  }

  function makePlot(cfg) {
    var plotW = cfg.w - cfg.l - cfg.r;
    var plotH = cfg.h - cfg.t - cfg.b;
    var yMin = (cfg.yMin === undefined) ? 0 : cfg.yMin;
    return {
      w: cfg.w,
      h: cfg.h,
      l: cfg.l,
      r: cfg.r,
      t: cfg.t,
      b: cfg.b,
      xMin: cfg.xMin,
      xMax: cfg.xMax,
      yMin: yMin,
      yMax: cfg.yMax,
      x: function (value) {
        return cfg.l + ((value - cfg.xMin) / (cfg.xMax - cfg.xMin)) * plotW;
      },
      y: function (value) {
        return cfg.t + plotH * (1 - (value - yMin) / (cfg.yMax - yMin));
      }
    };
  }

  function tickText(value) {
    return String(value).replace('-', '\u2212');
  }

  function buildAxes(plot, gridG, axesG, xTicks, yTicks, options) {
    var i;
    var plotRight = plot.w - plot.r;
    var xAxisY = (options && options.xAxisAtBottom) ? plot.y(plot.yMin) : plot.y(0);
    var yAxisX = plot.x(plot.xMin);
    var yTop = plot.y(plot.yMax);
    var yBottom = plot.y(plot.yMin);

    for (i = 0; i < xTicks.length; i += 1) {
      if (xTicks[i] === 0) continue;
      gridG.appendChild(svgEl('line', {
        x1: plot.x(xTicks[i]),
        y1: yTop,
        x2: plot.x(xTicks[i]),
        y2: yBottom
      }, 'grid'));
    }

    for (i = 0; i < yTicks.length; i += 1) {
      if (yTicks[i] === 0) continue;
      gridG.appendChild(svgEl('line', {
        x1: yAxisX,
        y1: plot.y(yTicks[i]),
        x2: plotRight,
        y2: plot.y(yTicks[i])
      }, 'grid'));
    }

    axesG.appendChild(svgEl('line', {
      x1: yAxisX,
      y1: xAxisY,
      x2: plotRight,
      y2: xAxisY
    }, 'axis'));

    axesG.appendChild(svgEl('line', {
      x1: yAxisX,
      y1: yTop,
      x2: yAxisX,
      y2: yBottom
    }, 'axis'));

    for (i = 0; i < xTicks.length; i += 1) {
      axesG.appendChild(svgEl('line', {
        x1: plot.x(xTicks[i]),
        y1: xAxisY,
        x2: plot.x(xTicks[i]),
        y2: xAxisY + 4
      }, 'tick'));

      var xLabel = svgEl('text', {
        x: plot.x(xTicks[i]),
        y: xAxisY + 16,
        'text-anchor': 'middle'
      }, 'tick-label');
      xLabel.textContent = tickText(xTicks[i]);
      axesG.appendChild(xLabel);
    }

    for (i = 0; i < yTicks.length; i += 1) {
      axesG.appendChild(svgEl('line', {
        x1: yAxisX - 4,
        y1: plot.y(yTicks[i]),
        x2: yAxisX,
        y2: plot.y(yTicks[i])
      }, 'tick'));

      var yLabel = svgEl('text', {
        x: yAxisX - 7,
        y: plot.y(yTicks[i]) + 3,
        'text-anchor': 'end'
      }, 'tick-label');
      yLabel.textContent = String(yTicks[i]);
      axesG.appendChild(yLabel);
    }
  }

  function boxPath(plot, left, right, height) {
    return [
      'M', plot.x(left), plot.y(0),
      'L', plot.x(left), plot.y(height),
      'L', plot.x(right), plot.y(height),
      'L', plot.x(right), plot.y(0),
      'Z'
    ].join(' ');
  }

  function pathFromPoints(points) {
    if (!points.length) return '';
    var d = 'M ' + points[0][0] + ' ' + points[0][1];
    for (var i = 1; i < points.length; i += 1) {
      d += ' L ' + points[i][0] + ' ' + points[i][1];
    }
    return d;
  }

  function format(value, digits) {
    if (digits === undefined) digits = 2;
    return Number(value).toFixed(digits);
  }

  function reducedMotion() {
    return window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  }

  function clamp(value, min, max) {
    return Math.min(max, Math.max(min, value));
  }

  function pingPong(value, min, max, direction) {
    if (value >= max) return { value: max, direction: -1 };
    if (value <= min) return { value: min, direction: 1 };
    return { value: value, direction: direction };
  }

  window.Viz = {
    svgEl: svgEl,
    makePlot: makePlot,
    buildAxes: buildAxes,
    boxPath: boxPath,
    pathFromPoints: pathFromPoints,
    format: format,
    tickText: tickText,
    reducedMotion: reducedMotion,
    clamp: clamp,
    pingPong: pingPong
  };
}());
