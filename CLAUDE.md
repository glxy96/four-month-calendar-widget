# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

macOS Notification Center widget displaying a 4-month calendar. Written in Swift/SwiftUI using the WidgetKit framework.

**Large widget**: 2×2 grid (先月、今月、来月、+2月)
**Extra Large widget**: 2×2 grid with larger fonts

## Build & Run

This is a Swift/SwiftUI project that requires Xcode. There is no `Package.swift` - the project must be integrated into an Xcode project:

1. Create a new Xcode macOS App project named `ThreeMonthCalendar`
2. Add a Widget Extension target named `CalendarWidget`
3. Replace/add the source files from this repository
4. Ensure `CalendarHelper.swift` is added to **both targets** (host app + widget extension)
5. Build with ⌘B, Run with ⌘R

Minimum deployment target: macOS 14.0

## Architecture

**Two targets with shared code:**
- `ThreeMonthCalendar` (host app) - Minimal app that displays instructions for adding the widget
- `CalendarWidgetExtension` (widget) - The actual calendar widget

**Shared/**
- `CalendarHelper.swift` - Date calculation utilities (month navigation, weekday detection, today check). Must be included in both targets.

**CalendarWidget/**
- `CalendarWidget.swift` - Widget definition with `TimelineProvider` that updates daily at midnight
- `CalendarWidgetBundle.swift` - Widget bundle entry point
- `Views/CalendarWidgetView.swift` - Root widget view with 2×2 grid layouts for both Large and Extra Large
- `Views/MonthView.swift` - Single month calendar grid with 6-week fixed height, unique IDs per month to avoid conflicts

**Layout modes:**
- `.systemLarge` - 2×2 grid (compact mode): [先月][今月] / [来月][+2月]
- `.systemExtraLarge` - 2×2 grid (non-compact): [先月][今月] / [来月][+2月]

**Key implementation details:**
- All months use 6-week (42-cell) fixed height for consistent alignment
- Each month has unique IDs (monthID-day-N) to prevent LazyVGrid conflicts
- Month titles format: "yyyy年M月" (e.g., "2026年2月")
- Today highlighted with red circle + white text
- Sundays in red, Saturdays in blue
- Japanese locale throughout
