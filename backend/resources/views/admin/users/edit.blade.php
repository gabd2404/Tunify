<x-layout title="Aggiorna Utente">

  <!-- [ Main Content ] start -->
  <div class="pc-container">
    <div class="pc-content">
      <!-- [ breadcrumb ] start -->
      <div class="page-header">
        <div class="page-block">
          <div class="row align-items-center">
            <div class="col-md-12">
              <ul class="breadcrumb">
                <li class="breadcrumb-item"><a href="../dashboard/index.html">Homee</a></li>
                <li class="breadcrumb-item"><a href="javascript: void(0)">Users</a></li>
                <li class="breadcrumb-item" aria-current="page">Add users</li>
              </ul>
            </div>
            <div class="col-md-12">
              <div class="page-header-title">
                <h2 class="mb-0">Aggiorna utente</h2>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- [ breadcrumb ] end -->


      <!-- [ Main Content ] start -->
      <div class="row">
        <!-- [ form-element ] start -->
        <div class="col-sm-6">
          <!-- Basic Inputs -->
          <form method="POST" action="{{ route('admin.doEdit.user') }}" class="card">
            @csrf
            <x-error></x-error>

            <x-success></x-success>
            <div class="card-header">
              <h5>Input Form</h5>
            </div>
            <div class="card-body">
              <div class="form-group">
                <input type="text" class="form-control form-control" id="user_id" name="user_id"
                  value="{{ $user_info['id'] }}" readonly>
              </div>
              <div class="form-group">
                <label class="form-label">Email Address</label>
                <input type="email" class="form-control form-control" placeholder="user@company.com" id="email"
                  name="email" value="{{ $user_info['email'] }}">
              </div>
              <div class="form-group">
                <label class="form-label" for="exampleInputPassword1">Password</label>
                <input type="password" class="form-control" id="exampleInputPassword1" placeholder="Inserisci una password per aggiornarla"
                  id="password" name="password">
                <small>Your password must be between 8 and 30 characters.</small>
              </div>
              <div class="form-group">
                <label class="form-label" for="roleSelect">Role</label>
                <select class="form-select" id="role" name="role">
                  <option @if ($user_info['role'] == 'admin') selected="selected" @endif value="admin">Admin</option>
                  <option @if ($user_info['role'] == 'customer') selected="selected" @endif value="customer">Customer</option>
                </select>
              </div>
            </div>
            <div class="card-footer pt-0">
              <button class="btn btn-primary me-2">Submit</button>
              <button type="reset" class="btn btn-light">Reset</button>
            </div>
          </form>
        </div>
        <!-- [ form-element ] end -->
      </div>
      <!-- [ Main Content ] end -->
    </div>
    </section>
    <!-- [ Main Content ] end -->
</x-layout>