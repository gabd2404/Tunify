<x-layout title="Impostazioni">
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
                                <h2 class="mb-0">Settings</h2>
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
                        <div class="col-lg-7 col-xxl-9">
                            <form action="{{ route('admin.settings.doEdit') }}" method="POST" class="tab-content"
                                id="user-set-tabContent">
                                @csrf
                                <div class="tab-pane fade show active" id="user-set-passwort" role="tabpanel"
                                    aria-labelledby="user-set-passwort-tab">
                                    <div class="card">

                                        <x-error></x-error>
                                        <x-success></x-success>

                                        <div class="card-header">
                                            <h5>Settings</h5>
                                        </div>
                                        <div class="card-body">
                                            <div class="form-group">
                                                <label class="col-form-label col-md-4 col-sm-12 text-md-end">App
                                                    Version</label>
                                                <div class="col-md-8 col-sm-12">
                                                    <input type="text" name="app_version" class="form-control"
                                                        value="{{ $settings['app_version'] }}">
                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <label class="col-form-label col-md-4 col-sm-12 text-md-end">App
                                                    Changelog</label>
                                                <div class="col-md-8 col-sm-12">
                                                    <input type="text" name="app_changelog" class="form-control"
                                                        value="{{ $settings['app_changelog'] }}">
                                                </div>
                                            </div>
                                            <div class="form-group">
                                                <label class="col-form-label col-md-4 col-sm-12 text-md-end">Apk
                                                    Link</label>
                                                <div class="col-md-8 col-sm-12">
                                                    <input type="text" name="apk_link" class="form-control"
                                                        value="{{ $settings['apk_link'] }}">
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="card">
                                    <div class="card-body text-end">
                                        <div class="btn btn-outline-secondary me-2">Cancel</div>
                                        <button type="submit" class="btn btn-primary">Update
                                    </div>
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