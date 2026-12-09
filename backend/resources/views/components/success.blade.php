@if (session('success'))
  <div class="alert alert-success" role="alert">
    <ul>
      @foreach (session('success') as $success)
          <li>{{ $success }}</li>
      @endforeach
    </ul>
  </div>
@endif
