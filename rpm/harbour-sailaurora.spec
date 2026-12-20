Name:       harbour-sailaurora
Summary:    Aurora and space weather for Sailfish OS
Version:    0.2.0
Release:    2
Group:      Qt/Qt
License:    MIT
URL:        https://www.mikko-tenhunen.com/sovellukset/jolla-sovellukset
Source0:    %{name}-%{version}.tar.bz2

Requires:   sailfishsilica-qt5

BuildRequires: pkgconfig(sailfishapp) >= 1.0.2
BuildRequires: pkgconfig(Qt5Core)
BuildRequires: pkgconfig(Qt5Gui)
BuildRequires: pkgconfig(Qt5Qml)
BuildRequires: pkgconfig(Qt5Quick)
BuildRequires: pkgconfig(Qt5Network)

%description
Sail Aurora is an aurora and space weather application for
Sailfish OS.

The application displays aurora activity, geomagnetic conditions,
local observation conditions and space weather products from
external data providers.

Version 0.2.0 adds the Finnish Space Weather Centre views,
remote observation images, improved home page navigation and
basic space weather information on the home page.

%prep
%setup -q -n %{name}-%{version}

%build
%qmake5
%make_build

%install
rm -rf %{buildroot}
%qmake5_install

%files
%defattr(-,root,root,-)

%{_bindir}/%{name}
%{_datadir}/applications/%{name}.desktop

%dir %{_datadir}/%{name}
%{_datadir}/%{name}/qml
%{_datadir}/%{name}/translations

%{_datadir}/icons/hicolor/86x86/apps/%{name}.png
%{_datadir}/icons/hicolor/108x108/apps/%{name}.png
%{_datadir}/icons/hicolor/128x128/apps/%{name}.png
%{_datadir}/icons/hicolor/172x172/apps/%{name}.png

%changelog
* Thu Oct 22 2026 Mikko Tenhunen <mikko@mikko-tenhunen.com> - 0.2.0-2
- Added Finnish Space Weather Centre.
- Added remote space weather observation images.
- Added R index and activity information to the home page.
- Added aurora probability and one-hour activity forecast views.
- Added Muonio all-sky camera view.
- Added Nurmijarvi K index view.
- Added ionosphere TEC map.
- Added geomagnetically induced current view.
- Added Solar Dynamics Observatory image.
- Improved home page navigation.
- Improved image loading, refresh and error states.
- Updated About page and application information.
- Removed unused Qt Positioning dependency.

* Tue Oct 20 2026 Mikko Tenhunen <mikko@mikko-tenhunen.com> - 0.1.0-1
- Initial release.
- Added NOAA geomagnetic activity information.
- Added local weather information.
- Added aurora and space weather views.
- Added aurora camera links.
- Added settings and application information pages.
