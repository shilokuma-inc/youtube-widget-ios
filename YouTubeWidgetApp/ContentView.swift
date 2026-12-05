//
//  ContentView.swift
//  YouTubeWidgetApp
//
//  Created by 村石 拓海 on 2024/05/12.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        // 大きな文字サイズや横向きでも著作権表示まで届くよう、画面に収まらないときはスクロールできるようにする
        GeometryReader { proxy in
            ScrollView {
                VStack {
                    Spacer(minLength: 0)
                    VStack {
                        Image(systemName: "globe")
                            .imageScale(.large)
                            .foregroundStyle(.tint)
                        Text("Hello, YouTube Widget!")
                    }
                    Spacer(minLength: 0)
                    CopyrightFooter()
                }
                .padding()
                .frame(maxWidth: .infinity, minHeight: proxy.size.height)
            }
        }
    }
}

/// このアプリの著作権表示。設定やライセンスの画面がまだ無いので、メインの画面のいちばん下に出す。
///
/// 権利を主張するのはこのアプリ自身のプログラム・絵・文章だけで、YouTube の名前・ロゴや動画・サムネイルは含めない。
struct CopyrightFooter: View {
    var body: some View {
        VStack(spacing: 4) {
            Text(verbatim: AppCopyright.allRightsReserved)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
                .accessibilityIdentifier("copyright_notice")
            Text("The program, artwork, and text of this app are protected by copyright and may not be copied, modified, or redistributed without permission.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .accessibilityIdentifier("copyright_description")
            Text("YouTube and the YouTube logo are trademarks of Google LLC. Videos, thumbnails, and other YouTube content belong to their respective owners.")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .accessibilityIdentifier("copyright_third_party")
        }
        .multilineTextAlignment(.center)
        .fixedSize(horizontal: false, vertical: true)
    }
}

#Preview {
    ContentView()
}
