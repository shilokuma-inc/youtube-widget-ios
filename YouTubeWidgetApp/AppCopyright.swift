//
//  AppCopyright.swift
//  YouTubeWidgetApp
//

import Foundation

/// このアプリの著作権表示。メインの画面のいちばん下に出す。
///
/// 権利を主張するのは、このアプリ自身のプログラム・絵・文章だけ。
/// YouTube の名前・ロゴや、動画・サムネイルなど YouTube から表示する内容は、それぞれの権利者のもの。
enum AppCopyright {
    /// 著作権表示（年と名義）。年はリポジトリの `LICENSE` の 1 行目に合わせる。どの言語でも訳さない
    static let notice = "© 2024 Takumi Muraishi"

    /// 権利をすべて留保することまで書いた表示。決まった言い回しなので訳さない
    static let allRightsReserved = "\(notice). All rights reserved."
}
