<x-layout title="Login">
  <div class="auth-main v1">
    <div class="auth-wrapper">
       
      <form method="POST" action="{{ route('admin.authenticate') }}"class="auth-form" >
        @csrf
        
        <div class="card my-5">
          <x-error></x-error>
          
          <div class="card-body">
            <div class="text-center">
              <img src="{{ asset('images/authentication/img-auth-login.png') }}" alt="images" class="img-fluid mb-3">
              <h4 class="f-w-500 mb-1">Login with your email</h4>
            </div>
            <div class="form-group mb-3 mt-3">
              <input type="email" id="email" name="email" class="form-control" id="floatingInput" placeholder="Email Address">
            </div>
            <div class="form-group mb-3">
              <input type="password" id="password" name="password" class="form-control" id="floatingInput1" placeholder="Password">
            </div>
            <div class="d-grid mt-4">
              <button type="submit" class="btn btn-primary">Login</button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</x-layout>