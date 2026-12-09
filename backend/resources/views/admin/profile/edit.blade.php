<x-layout title="Cambia Password">
    <!-- [ Main Content ] start -->
  <div class="pc-container">
    <div class="pc-content">
      <!-- [ breadcrumb ] start -->
      <div class="page-header">
        <div class="page-block">
          <div class="row align-items-center">
            <div class="col-md-12">
              <ul class="breadcrumb">
                <li class="breadcrumb-item"><a href="{{ route('admin.dashboard') }}">Homee</a></li>
                <li class="breadcrumb-item"><a href="javascript: void(0)">Users</a></li>
                <li class="breadcrumb-item" aria-current="page">Account Profile</li>
              </ul>
            </div>
            <div class="col-md-12">
              <div class="page-header-title">
                <h2 class="mb-0">Account Profile</h2>
              </div>
            </div>
          </div>
        </div>
      </div>
      <!-- [ breadcrumb ] end -->

      <!-- [ Main Content ] start -->
      <div class="row">
        <!-- [ sample-page ] start -->
        <div class="col-sm-12">
          <div class="row">
            <div class="col-lg-5 col-xxl-3">
              <div class="card overflow-hidden">
                <div class="card-body position-relative">
                  <div class="text-center mt-3">
                    <div class="chat-avtar d-inline-flex mx-auto">
                      <img class="rounded-circle img-fluid wid-90 img-thumbnail"
                        src="{{ asset('images/user/avatar-1.jpg') }}" alt="User image">
                      <i class="chat-badge bg-success me-2 mb-2"></i>
                    </div>
                    <h5 class="mb-0">{{ Auth::user()->name }}</h5>
                  </div>
                </div>
                <div class="nav flex-column nav-pills list-group list-group-flush account-pills mb-0" id="user-set-tab"
                  role="tablist" aria-orientation="vertical">
                  <a class="nav-link list-group-item list-group-item-action active" id="user-set-passwort-tab"
                    data-bs-toggle="pill" href="#user-set-passwort" role="tab" aria-controls="user-set-passwort"
                    aria-selected="false">
                    <span class="f-w-500"><i class="ph-duotone ph-key m-r-10"></i>Change Password</span>
                  </a>
                </div>
              </div>
              <div class="card">
                <div class="card-header">
                  <h5>Personal information</h5>
                </div>
                <div class="card-body position-relative">
                  <div class="d-inline-flex align-items-center justify-content-between w-100 mb-3">
                    <p class="mb-0 text-muted me-1">Email</p>
                    <p class="mb-0">{{ Auth::user()->email }}</p>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-lg-7 col-xxl-9">
              <form action="{{ route('admin.profile.edit') }}" method="POST" class="tab-content" id="user-set-tabContent">
                @csrf
                <div class="tab-pane fade show active" id="user-set-passwort" role="tabpanel"
                  aria-labelledby="user-set-passwort-tab">
                  <div class="card">

                    <x-error></x-error>
                    <x-success></x-success>

                    <div class="card-header">
                      <h5>Change Password</h5>
                    </div>
                    <div class="card-body">
                      <ul class="list-group list-group-flush">
                        <li class="list-group-item pt-0 px-0">
                          <div class="form-group row mb-0">
                            <label class="col-form-label col-md-4 col-sm-12 text-md-end">Current Password <span
                                class="text-danger">*</span>
                            </label>
                            <div class="col-md-8 col-sm-12">
                              <input type="password" Name="old_password" class="form-control">
                              <div class="form-text"> Forgot password? <a href="#" class="link-primary">Click here</a>
                              </div>
                            </div>
                          </div>
                        </li>
                        <li class="list-group-item px-0">
                          <div class="form-group row mb-0">
                            <label class="col-form-label col-md-4 col-sm-12 text-md-end">New Password <span
                                class="text-danger">*</span></label>
                            <div class="col-md-8 col-sm-12">
                              <input type="password" name="new_password" class="form-control">
                            </div>
                          </div>
                        </li>
                        <li class="list-group-item pb-0 px-0">
                          <div class="form-group row mb-0">
                            <label class="col-form-label col-md-4 col-sm-12 text-md-end">Confirm Password <span
                                class="text-danger">*</span></label>
                            <div class="col-md-8 col-sm-12">
                              <input type="password" name="new_password_confirm" class="form-control">
                            </div>
                          </div>
                        </li>
                      </ul>
                    </div>
                  </div>
                  <div class="card">
                    <div class="card-body text-end">
                      <div class="btn btn-outline-secondary me-2">Cancel</div>
                      <button type="submit" class="btn btn-primary">Change Password</div>
                    </div>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
        <!-- [ sample-page ] end -->
      </div>
      <!-- [ Main Content ] end -->
    </div>
  </div>
  <!-- [ Main Content ] end -->
</x-layout>