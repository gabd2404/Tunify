<x-layout title="Manage Artists">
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
                                <h2 class="mb-0">Manage Artists</h2>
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
                                                    Description
                                                </th>
                                                <th>
                                                    Image
                                                </th>
                                                <th>
                                                    Status
                                                </th>
                                            </thead>
                                            <tbody>
                                                @foreach ($artists as $artist)
                                                    <tr>
                                                        <td>{{ $artist['name'] }}</td>
                                                        <td>{{ $artist['description'] }}</td>
                                                        <td>
                                                            <img src="{{ $artist['poster_image'] }}" width="5%">
                                                        </td>
                                                        <td>
                                                            @if ($artist['status'] == 1)
                                                                <p style="background-color:green">Abilitato</p>
                                                            @else
                                                              <p style="background-color:red">Disabilitato</p>
                                                            @endif
                                                        </td>
                                                    </tr>
                                                @endforeach
                                            </tbody>

                                        </table>
                                        <nav aria-label="Page navigation example">
                                            <nav aria-label="Page navigation example">
                                                <ul class="pagination">
                                                    <li class="page-item"><a class="page-link"
                                                            href="{{ $artists->previousPageUrl() }}">Previous</a></li>
                                                            @php
                                                                $totalPages = ceil($artists->total() / $artists->perPage());
                                                            @endphp
                                                    @for ($i = 1; $i <= $totalPages; $i++)
                                                        <li class="page-item"><a class="page-link"
                                                            href="{{ $artists->url($i) }}">{{ $i }}</a></li>
                                                    @endfor
                                                    <li class="page-item"><a class="page-link"
                                                            href="{{ $artists->nextPageUrl() }}">Next</a>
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
