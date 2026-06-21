# Minimal Day & Clock Widget

A simple KDE Plasma widget that displays the current day, date, and live time in a clean, transparent layout.

## Features

- Large day display
- Current date and time
- Updates every second
- Transparent background
- Minimal design with no Plasma widget chrome
- Works well with custom desktop themes

## Result

![output](output.png)

## Requirements

- KDE Plasma 5 or Plasma 6
- QtQuick 2.15
- Plasma Frameworks
- Any fonts you want to use installed on your system

## Installation

Place the widget files in the following structure:

```text
widget-name/
├── metadata.json
├── contents/
│   └── ui/
│       └── main.qml
└── README.md
```

Install the widget:

**Plasma 6**

```bash
kpackagetool6 --type Plasma/Applet --install widget-name
```

**Plasma 5**

```bash
kpackagetool5 --type Plasma/Applet --install widget-name
```

Then:

1. Right-click your desktop.
2. Select **Add Widgets**.
3. Find the widget in the list.
4. Add it to your desktop.

## Customization

### Fonts

Set the fonts to any installed font on your system.

Example:

```qml
font.family: "Your Font Name"
```

For the day label:

```qml
font.family: "Your Font Name"
font.pointSize: 80
```

For the date and time:

```qml
font.family: "Your Font Name"
font.pointSize: 16
```

### Text Color

Change the text color by editing:

```qml
color: "#201913"
```

### Position

Adjust the vertical position by changing:

```qml
anchors.topMargin: 64
```

## License

MIT License.
