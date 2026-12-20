import QtQuick 2.6
import Sailfish.Silica 1.0

import "pages" as Pages
import "cover" as Cover
import "services" as Services

ApplicationWindow {
    id: applicationWindow

    Services.RwcService {
        id: globalRwcService
    }

    initialPage: Component {
        Pages.HomePage {
            rwcService: globalRwcService
        }
    }

    cover: Component {
        Cover.CoverPage {
            rwcService: globalRwcService
        }
    }

    allowedOrientations:
        defaultAllowedOrientations
}
