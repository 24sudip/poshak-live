<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
class CheckReffer
{

   public function handle($request, Closure $next)
    {
        $allowedDomain = 'poshaklive.com'; // Replace with your actual
        $referer =  $request->getHost();
        if ($referer && strpos($referer, $allowedDomain) !== false) {
            return $next($request);
        }
        abort(403, 'Unauthorized access.');
    }

}
