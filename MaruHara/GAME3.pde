// GAME3（母親ステージ）専用の設定。画像・会話・速度をこのタブで変更できます。

// ヘッダー左右の顔画像は StageTheme.pde でステージ別に設定する。

// GAME3の返信が上がる速度と、次の返信が出る間隔。
float GAME3_INITIAL_MESSAGE_SPEED = 2.2;
float GAME3_MAX_MESSAGE_SPEED = 5.0;
float GAME3_SPEED_RAMP_AMOUNT = 0.6;
int GAME3_SPEED_RAMP_FRAMES = 900;
int GAME3_MESSAGE_SPAWN_GAP = 180;
Game1ConversationData[] game3Conversations = {
  new Game1ConversationData("今日から急に寒くなったね！風邪ひいてない？暖かくして寝るんだよ",
    new Game1ReplyData[] {
      new Game1ReplyData("大丈夫だよ！心配してくれてありがとう", true),
      new Game1ReplyData("ちゃんと暖かい格好してるよ", true),
      new Game1ReplyData("そっちも風邪ひかないように気をつけてね", true),
      new Game1ReplyData("元気いっぱいだから安心してね", true),
      new Game1ReplyData("もう子供じゃないからいいよ", false),
      new Game1ReplyData("自分の体調管理はできているから心配いらない", false)
    }
  ),
  new Game1ConversationData("地元の野菜とお菓子、ダンボールで送ったよ！明日届くはず",
    new Game1ReplyData[] {
      new Game1ReplyData("わー！いつも本当にありがとう", true),
      new Game1ReplyData("めっちゃ嬉しい！届くの楽しみ", true),
      new Game1ReplyData("お菓子まで入れてくれたの！最高", true),
      new Game1ReplyData("助かるよ！大事に食べるね", true),
      new Game1ReplyData("いつも気を遣わなくていい", false),
      new Game1ReplyData("こっちでも買えるから無理しないで", false)
    }
  ),
  new Game1ConversationData("ちゃんと自炊してる？コンビニ弁当ばっかりになってない！？",
    new Game1ReplyData[] {
      new Game1ReplyData("ちゃんと野菜も食べてるよ！安心してください", true),
      new Game1ReplyData("昨日は教えてもらったレシピで作ったよ", true),
      new Game1ReplyData("頑張ってるよ！今度写真送るね", true),
      new Game1ReplyData("大丈夫！健康には気をつけてるよ", true),
      new Game1ReplyData("食事のことは自分で気をつけているよ", false),
      new Game1ReplyData("忙しいときは外で済ませるから", false)
    }
  ),
  new Game1ConversationData("最近、仕事（学校）の調子はどう？無理してない？",
    new Game1ReplyData[] {
      new Game1ReplyData("大変なこともあるけど楽しくやってるよ", true),
      new Game1ReplyData("みんな優しいから頑張れてるよ", true),
      new Game1ReplyData("応援してくれてありがとう！頑張るね", true),
      new Game1ReplyData("充実してるよ！今度ゆっくり話聞くね", true),
      new Game1ReplyData("特に話せるようなことはない", false),
      new Game1ReplyData("いつも通りだから気にしないで", false)
    }
  ),
  new Game1ConversationData("今テレビでそっちの地域の美味しいお店やってたよ！行ったことある！？",
    new Game1ReplyData[] {
      new Game1ReplyData("えー！どのお店！？今度行ってみる", true),
      new Game1ReplyData("知ってる！あそこ本当に美味しいんだよ", true),
      new Game1ReplyData("今度こっちに来たとき一緒に行こうよ", true),
      new Game1ReplyData("すごい偶然！ちょうど気になってたんだ", true),
      new Game1ReplyData("あまりそういうお店には行かない", false),
      new Game1ReplyData("最近は休日も家で過ごすことが多い", false)
    }
  ),
  new Game1ConversationData("ちょっと教えてほしいんだけど、スマホの写真ってどうやって送るんだっけ？",
    new Game1ReplyData[] {
      new Game1ReplyData("いいよ！今電話して一緒にやろうか", true),
      new Game1ReplyData("画面の左下にあるマークを押すんだよ", true),
      new Game1ReplyData("すぐ教えるね！ゆっくりで大丈夫だよ", true),
      new Game1ReplyData("覚えたら簡単だから一緒にやってみよう", true),
      new Game1ReplyData("ネットで検索すればすぐ出てくるから", false),
      new Game1ReplyData("今はちょっと手が離せないからあとにして", false)
    }
  ),
  new Game1ConversationData("今週末、特に予定なかったら帰ってこない？好きなハンバーグ作るよ",
    new Game1ReplyData[] {
      new Game1ReplyData("やったー！絶対帰る", true),
      new Game1ReplyData("ハンバーグ食べたい！楽しみにしてる", true),
      new Game1ReplyData("久しぶりだし顔出しに行くね", true),
      new Game1ReplyData("嬉しい！お土産も買っていくね", true),
      new Game1ReplyData("週末はこっちでゆっくり過ごしたい", false),
      new Game1ReplyData("また時間ができたときに連絡するし", false)
    }
  ),
  new Game1ConversationData("部屋片付けてたら、あなたが小さい頃の写真が出てきたよ！懐かしい",
    new Game1ReplyData[] {
      new Game1ReplyData("えー！見たい！写真撮って送って", true),
      new Game1ReplyData("懐かしいね！そんなのも残ってたんだ", true),
      new Game1ReplyData("恥ずかしいけどちょっと見てみたい", true),
      new Game1ReplyData("今度帰ったときに一緒に見ようよ", true),
      new Game1ReplyData("昔の写真はもう見ないよ", false),
      new Game1ReplyData("そちらで好きに処分してくれて構わないよ", false)
    }
  ),
  new Game1ConversationData("うちの犬（猫）、最近ずっと玄関であなたの帰り待ってるみたいだよ",
    new Game1ReplyData[] {
      new Game1ReplyData("えええ！可愛すぎる！早く会いたい", true),
      new Game1ReplyData("もうすぐ帰るから待っててねって伝えて", true),
      new Game1ReplyData("癒やされる！写真も送ってほしい", true),
      new Game1ReplyData("覚えててくれてるんだ！嬉しい", true),
      new Game1ReplyData("すぐに慣れてくれると思う", false),
      new Game1ReplyData("しばらくは帰れそうにないからよろしく", false)
    }
  ),
  new Game1ConversationData("お誕生日おめでとう！元気に育ってくれて本当にありがとう",
    new Game1ReplyData[] {
      new Game1ReplyData("ありがとう！生んでくれて感謝してるよ", true),
      new Game1ReplyData("一番に連絡くれて嬉しい！ありがとう", true),
      new Game1ReplyData("これからも親孝行できるように頑張るね", true),
      new Game1ReplyData("ありがとう！お父さんお母さんも元気でね", true),
      new Game1ReplyData("もう祝ってもらうような歳でもないよ", false)
    }
  ),
  new Game1ConversationData("プレゼント届いたよ！わざわざ気を遣ってくれてありがとうね",
    new Game1ReplyData[] {
      new Game1ReplyData("喜んでもらえてよかった！いつもありがとう", true),
      new Game1ReplyData("似合うと思って選んだんだ！使ってね", true),
      new Game1ReplyData("日頃の感謝だよ！これからも元気でいてね", true),
      new Game1ReplyData("気に入ってくれたなら大成功だよ", true),
      new Game1ReplyData("別に気にしないで", false),
      new Game1ReplyData("必要なものがあればまた言って", false)
    }
  ),
  new Game1ConversationData("最近全然連絡ないから、元気にしてるかなってちょっと心配してたよ",
    new Game1ReplyData[] {
      new Game1ReplyData("ごめんね！バタバタしてたけど元気だよ", true),
      new Game1ReplyData("心配かけてごめん！これからはマメに連絡するね", true),
      new Game1ReplyData("気にかけてくれてありがとう！声聞きたくなった", true),
      new Game1ReplyData("ごめんね！今週末にでも電話するよ", true),
      new Game1ReplyData("何かあればこっちから連絡する", false),
      new Game1ReplyData("元気だからわざわざ心配しなくて大丈夫", false)
    }
  ),
  new Game1ConversationData("なんだか声に元気がない気がするけど、何か嫌なことでもあった？",
    new Game1ReplyData[] {
      new Game1ReplyData("やっぱりわかるんだね！ちょっと聞いてほしい", true),
      new Game1ReplyData("優しい言葉ありがとう！すごく救われたよ", true),
      new Game1ReplyData("ちょっと疲れてただけだよ！心配してくれてありがとう", true),
      new Game1ReplyData("話したら元気出てきた！いつも味方でいてくれてありがとう", true),
      new Game1ReplyData("自分のことだから自分で解決する", false),
      new Game1ReplyData("特に話すような悩みはないから大丈夫だ", false)
    }
  ),
  new Game1ConversationData("お正月（連休）、そっちはいつから休みなの？帰ってこれそう？",
    new Game1ReplyData[] {
      new Game1ReplyData("30日から休みだよ！もちろん帰るね", true),
      new Game1ReplyData("早くみんなに会いたいから絶対帰るよ", true),
      new Game1ReplyData("帰れるように仕事片付けてるよ！楽しみ", true),
      new Game1ReplyData("もちろん！家族みんなでゆっくり過ごそうね", true),
      new Game1ReplyData("今回はこっちで過ごす予定にしている", false),
      new Game1ReplyData("連休は予定が詰まっているから見送る", false)
    }
  ),
  new Game1ConversationData("離れて暮らしていても、あなたはいつまでも大切な家族だからね",
    new Game1ReplyData[] {
      new Game1ReplyData("私も家族が大好きだよ！いつも本当にありがとう", true),
      new Game1ReplyData("離れていてもずっと一番大切な存在だよ", true),
      new Game1ReplyData("これからもずっと元気で長生きしてね", true),
      new Game1ReplyData("そう言ってもらえて幸せだよ！またすぐ帰るね", true),
      new Game1ReplyData("もう自立しているから自分のことは大丈夫だ", false),
      new Game1ReplyData("そちらも自分たちの生活を大切にして", false)
    }
  )
};
void GAME3() {
  GAME1();

  // 画面内に追加画像を表示する場合の例。
  // PImage game3Image = images[IMG_GAME3];
  // if (game3Image != null) image(game3Image, x, y, w, h);
}
