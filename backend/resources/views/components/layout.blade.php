<!DOCTYPE html>
<html lang="en">
<!-- [Head] start -->

<head>
  <title>{{ $title ?? "Titolo default"}}</title>
  
  <!-- [Meta] -->
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=0, minimal-ui" />
  <meta http-equiv="X-UA-Compatible" content="IE=edge" />
  <link rel="stylesheet" href="https://unpkg.com/simplebar@latest/dist/simplebar.css"/>
  <script src="https://unpkg.com/simplebar@latest/dist/simplebar.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
   <script src="https://unpkg.com/feather-icons"></script>
  
  @vite(['resources/css/app.css', 'resources/js/app.js'])
</head>
<body data-pc-preset="preset-1" data-pc-sidebar-theme="light" data-pc-sidebar-caption="true" data-pc-direction="ltr" data-pc-theme="dark">

   <!-- Inizialize Sidebar -->
    @if(Auth::check() && Auth::user()->role === 'admin'):
     @include('layouts.sidebar')
    @endif

    <!-- Inizialize Header -->
    @if(Auth::check() && Auth::user()->role === 'admin'):
      @include('layouts.header')
    @endif
   
   
   

    <div class="vh-100">
      {{ $slot }}
    </div>
</body>
</html>