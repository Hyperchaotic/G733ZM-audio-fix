Name:           g733zm-audio-fix
Version:        1.0
Release:        1%{?dist}
Summary:        Audio fix for ASUS G733ZM

License:        MIT
BuildArch:      noarch

Source0:        hda-jack-retask.fw
Source1:        hda-jack-retask.conf

%description
Installs the HDA jack retask firmware and modprobe configuration
for the ASUS G733ZM audio fix.

%install
install -D -m 644 %{SOURCE0} \
    %{buildroot}/usr/lib/firmware/hda-jack-retask.fw

install -D -m 644 %{SOURCE1} \
    %{buildroot}/etc/modprobe.d/hda-jack-retask.conf

%files
/usr/lib/firmware/hda-jack-retask.fw
/etc/modprobe.d/hda-jack-retask.conf

%changelog
* Sun Jun 07 2026 Hyperchaotic <none> - 1.0-1
- Initial package
