// SigningConfig.swift
//
// Trust anchors for the auto-updater's code-signature verification.
// Team ID is PUBLIC information — Apple embeds it in every signed binary's
// certificate chain, extractable via `codesign -dvv` on any shipped app.
// It is not a secret and is committed here as a plain constant.
//
// NOTE: `kTrustedTeamID` is currently a PLACEHOLDER. It MUST be replaced
// with the real Oxygn Apple Developer Team ID (10-character alphanumeric)
// before the first signed release. The CI preflight in .github/workflows/
// release.yml will reject any placeholder value; see plan Step 13 and
// Step 31 preflight (X7-M1, X8-M1).
//
// TODO(release-blocker): replace "XXXXXXXXXX" with real Team ID once
// Apple Developer enrollment completes. Do NOT commit that PR until
// the Team ID is confirmed.

import Foundation

/// Bundle identifier the updater expects the downloaded .app to have.
public let kTrustedBundleID = "com.oxygn.aiusagebarpro"

/// Apple Developer Team ID the updater expects the downloaded .app to be signed by.
///
/// PLACEHOLDER — replace before first release. See file header for details.
public let kTrustedTeamID = "XXXXXXXXXX"
