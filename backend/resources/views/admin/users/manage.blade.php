<x-layout title="Manage Users">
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
                                <h2 class="mb-0">Manage Users</h2>
                                <x-error></x-error>
              
              <x-success></x-success>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <!-- [ breadcrumb ] end -->

            <!-- [ Main Content ] start -->
            <div class="row">
                <!-- [ sample-page ] start -->
                <div class="col-12">
                    <div class="row">
                        <div class="card">
                            
                            <div class="card-body">
                                <div class="card-body table-border-style">
                                    <div class="table-responsive">
                                        <table class="table">
                                            <thead>
                                                <th>
                                                    Name
                                                </th>
                                                <th>
                                                    Role
                                                </th>
                                                <th>
                                                    Email
                                                </th>
                                                <th>
                                                    Azioni
                                                </th>
                                            </thead>
                                            <tbody>
                                                @foreach ($users as $user)
                                                    <tr>
                                                        <td>{{ $user['name'] }}</td>
                                                        <td>{{ $user['role'] }}</td>
                                                        <td>{{ $user['email'] }}</td>
                                                        <td>
                                                            <div class="container">
                                                                <div class="row">
                                                                    <div class="col-2">
                                                                        <a class="fas fa-trash" style="color: rgb(255, 0, 0);" href="{{ route('admin.delete.user', $user['id']) }}"></a>
                                                                    </div>
                                                                    <div class="col-2">
                                                                        <a class="fas fa-edit" style="color: rgb(116, 192, 252);" href="{{ route('admin.edit.user', $user['id']) }}"></a>
                                                                    </div>
                                                             
                                                                </div>
                                                            </div>
                                                        </td>
                                                    </tr>
                                                @endforeach
                                            </tbody>

                                        </table>
                                        <nav aria-label="Page navigation example">
                                            <nav aria-label="Page navigation example">
                                                <ul class="pagination">
                                                    <li class="page-item"><a class="page-link"
                                                            href="{{ $users->previousPageUrl() }}">Previous</a></li>
                                                            @php
                                                                $totalPages = ceil($users->total() / $users->perPage());
                                                            @endphp
                                                    @for ($i = 1; $i <= $totalPages; $i++)
                                                        <li class="page-item"><a class="page-link"
                                                            href="{{ $users->url($i) }}">{{ $i }}</a></li>
                                                    @endfor
                                                    <li class="page-item"><a class="page-link"
                                                            href="{{ $users->nextPageUrl() }}">Next</a>
                                                    </li>
                                                </ul>
                                            </nav>
                                        </nav>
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
