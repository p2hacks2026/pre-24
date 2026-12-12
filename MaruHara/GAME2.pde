// GAME2（彼女ステージ）専用の会話データ。

// ヘッダー左右の顔画像は StageTheme.pde でステージ別に設定する。

// GAME2の返信が上がる速度と、次の返信が出る間隔。
float GAME2_INITIAL_MESSAGE_SPEED = 2.2;
float GAME2_MAX_MESSAGE_SPEED = 5.0;
float GAME2_SPEED_RAMP_AMOUNT = 0.6;
int GAME2_SPEED_RAMP_FRAMES = 900;
int GAME2_MESSAGE_SPAWN_GAP = 180;

Game1ConversationData[] game2Conversations = {
  new Game1ConversationData("今日、バイト早く終わりそう",
    new Game1ReplyData[] {
      new Game1ReplyData("今日はデートできるじゃん", true),
      new Game1ReplyData("昨日は会えなくて寂しかったな", false),
      new Game1ReplyData("今から迎えに行くね", true),
      new Game1ReplyData("駅前のお店まだ開いてるよ", true),
      new Game1ReplyData("実は昨日から少し体調が悪いんだ", false),
      new Game1ReplyData("久しぶりに二人で夜ご飯だね", true)
    }
  ),
  new Game1ConversationData("数学のテスト100点だった",
    new Game1ReplyData[] {
      new Game1ReplyData("さすが私の彼氏", true),
      new Game1ReplyData("私は再試験が決まったよ", false),
      new Game1ReplyData("これから数学は全部任せた", true),
      new Game1ReplyData("ちなみに私は学年最下位でした", false),
      new Game1ReplyData("あんなに勉強してたもんね、おめでとう", true),
      new Game1ReplyData("今日は満点祝いだね", true)
    }
  ),
  new Game1ConversationData("ごめん、また寝坊した",
    new Game1ReplyData[] {
      new Game1ReplyData("わかった", true),
      new Game1ReplyData("正直、かなり傷ついてる", false),
      new Game1ReplyData("今度こそ目覚まし買ってよ", true),
      new Game1ReplyData("急いでも信号無視は絶対しないで", true),
      new Game1ReplyData("楽しみにしてたのは私だけだったのかな", false),
      new Game1ReplyData("次に寝坊したらお昼おごりだからね", true)
    }
  ),
  new Game1ConversationData("初めて唐揚げ作ってみた",
    new Game1ReplyData[] {
      new Game1ReplyData("初めてにしては上手すぎる", true),
      new Game1ReplyData("写真の奥で何か燃えてるよ", true),
      new Game1ReplyData("去年、友達が油で大火傷したんだよね", false),
      new Game1ReplyData("ちょっと待って、早く火を止めて", true),
      new Game1ReplyData("火傷の跡ってなかなか消えないんだよ", false),
      new Game1ReplyData("無事だったら今度は一緒に作ろう", true)
    }
  ),
  new Game1ConversationData("クレーンゲームに1万円使った笑",
    new Game1ReplyData[] {
      new Game1ReplyData("それもう買ったほうが安いじゃん", true),
      new Game1ReplyData("今月の生活費、もうほとんど残ってないよね", false),
      new Game1ReplyData("そうなの", true),
      new Game1ReplyData("私の欲しかったぬいぐるみじゃん", true),
      new Game1ReplyData("先月もお金が足りなくて困ってたよね", false),
      new Game1ReplyData("せめて元は取って帰ってきてね", true)
    }
  ),
  new Game1ConversationData("昨日スマホ落として画面割れた",
    new Game1ReplyData[] {
      new Game1ReplyData("二人の写真だけは絶対消さないで", true),
      new Game1ReplyData("買ってからまだ一週間しか経ってないよね", false),
      new Game1ReplyData("まだ電源つくじゃん、助かったね", true),
      new Game1ReplyData("ガラスの破片に触っちゃだめだよ", true),
      new Game1ReplyData("去年も同じ理由で買い替えたんだよね", false),
      new Game1ReplyData("今度こそ頑丈なケース買おう", true)
    }
  ),
  new Game1ConversationData("お母さんが退院できるって",
    new Game1ReplyData[] {
      new Game1ReplyData("退院おめでとうございます", true),
      new Game1ReplyData("また家族みんなで旅行できるね", true),
      new Game1ReplyData("一時は命も危なかったんだよね", false),
      new Game1ReplyData("お母さんの好きなケーキ買っていこう", true),
      new Game1ReplyData("入院中にもっと会いに行けばよかったな", false),
      new Game1ReplyData("元気になってくれて本当によかった", true)
    }
  ),
  new Game1ConversationData("今日、付き合って1年だね",
    new Game1ReplyData[] {
      new Game1ReplyData("去年の今頃は別の子と付き合ってたよね", false),
      new Game1ReplyData("祝・交際一周年", true),
      new Game1ReplyData("今日は二人の記念日だよ", true),
      new Game1ReplyData("来年も絶対一緒にお祝いしよう", true),
      new Game1ReplyData("あの頃は本当に浮気を疑ってたんだよ", false),
      new Game1ReplyData("目指せ交際百周年", true)
    }
  ),
  new Game1ConversationData("実家で新しく犬を飼うことになった",
    new Game1ReplyData[] {
      new Game1ReplyData("ついに新しい家族が増えるね", true),
      new Game1ReplyData("去年亡くなったポチにも会いたいな", false),
      new Game1ReplyData("名前決めるの私も参加したい", true),
      new Game1ReplyData("今度からデートはドッグランだね", true),
      new Game1ReplyData("ポチが亡くなった日は本当につらかったね", false),
      new Game1ReplyData("早く新しい家族に会わせて", true)
    }
  ),
  new Game1ConversationData("元カノから連絡来たんだけど笑",
    new Game1ReplyData[] {
      new Game1ReplyData("二人きりで会うのは絶対禁止", true),
      new Game1ReplyData("前にも同じことで喧嘩したよね", false),
      new Game1ReplyData("私という彼女がいることを忘れないで", true),
      new Game1ReplyData("間違えてハートとか送らないでよ", true),
      new Game1ReplyData("あのときは本気で別れようと思った", false),
      new Game1ReplyData("今度はちゃんと断ってきてね", true)
    }
  ),
  new Game1ConversationData("第一志望から内定もらった",
    new Game1ReplyData[] {
      new Game1ReplyData("これで就活卒業だね", true),
      new Game1ReplyData("今日は内定祝いで焼肉だね", true),
      new Game1ReplyData("私は今日も不採用だったよ", false),
      new Game1ReplyData("夢だった仕事に就けるじゃん", true),
      new Game1ReplyData("一緒に受けた友達は落ちちゃったみたいだね", false),
      new Game1ReplyData("本当におめでとう、自慢の彼氏だよ", true)
    }
  ),
  new Game1ConversationData("車ぶつけちゃった。怪我はないよ",
    new Game1ReplyData[] {
      new Game1ReplyData("まずは無事でいてくれてよかった", true),
      new Game1ReplyData("一歩間違えたら死んでたかもしれないんだよ", false),
      new Game1ReplyData("ちゃんと警察に連絡してね", true),
      new Game1ReplyData("動揺してるなら今は運転しちゃだめだよ", true),
      new Game1ReplyData("去年あそこで亡くなった人がいるんだよね", false),
      new Game1ReplyData("お願いだから自分の命を大切にして", true)
    }
  ),
  new Game1ConversationData("明日、おじいちゃんのお葬式なんだ",
    new Game1ReplyData[] {
      new Game1ReplyData("おじいちゃんのご冥福をお祈りします", false),
      new Game1ReplyData("明日の朝、私が車で送っていくよ", true),
      new Game1ReplyData("必要なものがあったら今のうちに買っておこう", true),
      new Game1ReplyData("もう一度おじいちゃんに会いたかったな", false),
      new Game1ReplyData("香典袋なら私の家にあるよ", true),
      new Game1ReplyData("困ったときはいつでも私を頼ってね", true)
    }
  ),
  new Game1ConversationData("クリスマス、一緒に過ごせそう",
    new Game1ReplyData[] {
      new Game1ReplyData("今年こそイルミネーション見に行こう", true),
      new Game1ReplyData("去年は一人でクリスマスを過ごしたな", false),
      new Game1ReplyData("プレゼント交換もしようね", true),
      new Game1ReplyData("去年みたいに直前で予定入れないでよ", true),
      new Game1ReplyData("去年のドタキャンは本当に悲しかった", false),
      new Game1ReplyData("サンタの格好して迎えに来てね", true)
    }
  ),
  new Game1ConversationData("来月から遠距離になっちゃうね",
    new Game1ReplyData[] {
      new Game1ReplyData("浮気したら絶対許さないからね", true),
      new Game1ReplyData("正直、遠距離でうまくいく自信がない", false),
      new Game1ReplyData("毎晩電話するって約束しよう", true),
      new Game1ReplyData("次に会う日を今から決めておこう", true),
      new Game1ReplyData("もう毎日会えなくなるんだね", false),
      new Game1ReplyData("距離なんかに負けずに付き合っていこうね", true)
    }
  )
};
void GAME2() {
  GAME1();

  // 画面内に追加画像を表示する場合の例。
  // PImage game2Image = images[IMG_GAME2];
  // if (game2Image != null) image(game2Image, x, y, w, h);
}
