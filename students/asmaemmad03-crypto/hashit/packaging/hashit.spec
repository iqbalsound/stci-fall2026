Name:      hashit
Version:   %{ver}
Release:   1
Summary:   Print SHA-256 hashes of files
License:   MIT
BuildArch: noarch

%description
A small tool that prints SHA-256 hashes of files.

%install
install -D -m 755 %{src}/hashit %{buildroot}/usr/bin/hashit

%files
/usr/bin/hashit
