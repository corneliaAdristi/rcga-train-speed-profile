function y = MovingAverage(x, span)
% MOVINGAVERAGE  Centered moving average with a shrinking window at the ends.
%
%   y = MovingAverage(x, span)
%
%   Equivalent to smooth(x, span, 'moving') from the Curve Fitting Toolbox,
%   without the toolbox dependency. The output keeps the shape of x.
%   span is rounded down to an odd number; the first and last points are
%   not smoothed, the second and second to last use a 3 point window, and
%   so on, exactly like smooth.

    if nargin < 2
        span = 5;
    end

    span = 2*floor(span/2) + 1;
    half = (span - 1)/2;
    n = numel(x);

    y = x;
    for i = 1:n
        w = min([half, i-1, n-i]);
        y(i) = mean(x(i-w:i+w));
    end

end
