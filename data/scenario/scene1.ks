[_tb_system_call storage=system/_scene1.ks]

[cm  ]
[playbgm  volume="20"  time="1000"  loop="true"  storage="music.ogg"  ]
[bg  time="10"  method="crossfade"  storage="背景.jpg"  ]
[wait  time="500"  ]
[chara_show  name="坊っちゃま"  time="10"  wait="true"  storage="chara/2/坊っちゃま.png"  width="1280"  height="720"  left=""  top=""  reflect="false"  ]
[chara_show  name="メイド"  time="100"  wait="true"  storage="chara/1/メイド.png"  width="1280"  height="720"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
#メイド
坊っちゃま、最近つまみ食いが増えたのではなくて？[l][p]

[_tb_end_text]

[tb_start_text mode=1 ]
#坊っちゃま
（また始まった）[l][p]
[_tb_end_text]

[tb_start_text mode=1 ]
#メイド
坊っちゃまの体重管理もメイドである私の勤め[l][p]
[_tb_end_text]

[tb_start_text mode=1 ]
#坊っちゃま
そうかな？[l][p]
[_tb_end_text]

[tb_start_text mode=1 ]
#メイド
そうです[l][p]
[_tb_end_text]

[tb_start_text mode=1 ]
#メイド
というわけでチョコレートケーキを用意しました[r][p]
目の前の誘惑に耐えてこそ、これから先のつまみ食いも減るわけです[l][p]
[_tb_end_text]

[tb_start_text mode=1 ]
#坊っちゃま
（どういう理屈？）[l][p]
[_tb_end_text]

[tb_start_text mode=1 ]
#坊っちゃま
（でもまずい、実際おやつ時の３時。こんな誘惑に耐えきれない）[r][p]
（よし、メイドにバレないように盗み食いしよう）[l][p]
[_tb_end_text]

[tb_start_text mode=1 ]
#メイド
（あの目はチョコレートケーキを狙っている目ですわ。）[p]
（坊っちゃまが手を伸ばす前に止めてみせます）[l][p]
[_tb_end_text]

[tb_hide_message_window  ]
*start

[tb_eval  exp="f.shot=Math.floor(Math.random()*(5000-2000+1)+2000)"  name="shot"  cmd="="  op="r"  val="2000"  val_2="5000"  ]
[tb_eval  exp="f.quick=Math.floor(Math.random()*(1500-500+1)+500)"  name="quick"  cmd="="  op="r"  val="500"  val_2="1500"  ]
[tb_ptext_show  x="1281"  y="205"  size="35"  color="0xffffff"  time="1000"  text="&f.shot"  anim="false"  face="fantasy"  edge="0xeb1111"  shadow="undefined"  ]
[tb_ptext_show  x="1296"  y="172"  size="35"  color="0xffffff"  time="1000"  text="&f.quick"  face="fantasy"  anim="false"  edge="0xeb1111"  shadow="undefined"  ]
[playbgm  volume="10"  time="1000"  loop="true"  storage="unmeinowaltz_cello.mp3"  ]
[glink  color="black"  storage="scene1.ks"  size="20"  text="早撃ちスタート"  autopos="false"  target="*aizu"  x="523"  y="460"  width=""  height=""  _clickable_img=""  ]
[s  ]
*aizu

[clickable  storage="scene1.ks"  x="0"  y="0"  width="1280"  height="720"  target="*otetsuki"  _clickable_img=""  ]
[tb_start_tyrano_code]
[wait time=&f.shot]
[_tb_end_tyrano_code]

[glink  color="black"  storage="scene1.ks"  size="20"  text="止めろ！"  target="*clear"  x="523"  y="460"  width=""  height=""  _clickable_img=""  ]
[stopbgm  time="1000"  ]
*miss

[tb_start_tyrano_code]
[wait time=&f.quick]
[_tb_end_tyrano_code]

[cm  ]
[chara_hide_all  time="1"  wait="true"  ]
[playbgm  volume="40"  time="1000"  loop="false"  storage="時代劇演出2.mp3"  ]
[tb_image_show  time="1000"  name="img_35"  storage="default/無題323_20260814202136.PNG"  width="640"  height="480"  x="310"  y="150"  _clickable_img=""  ]
[tb_image_hide  time="1"  ]
[chara_show  name="坊っちゃま"  time="10"  wait="true"  storage="chara/2/坊っちゃま.png"  width="1280"  height="720"  left=""  top=""  reflect="false"  ]
[chara_show  name="メイド"  time="10"  wait="true"  left=""  top=""  width="1280"  height="720"  reflect="false"  storage="chara/1/メイド.png"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
#坊っちゃま
やったぁ！ケーキ、ゲット[l][p]
[_tb_end_text]

[tb_hide_message_window  ]
[tb_ptext_show  x="374"  y="223"  size="40"  color="0xfffcfc"  time="1000"  text="遅かった・・ゲームオーバー"  anim="false"  face="fantasy"  edge="0xeb1111"  shadow="undefined"  ]
[wait  time="3000"  ]
[tb_ptext_hide  time="1000"  ]
[chara_hide_all  time="1"  wait="true"  ]
[stopbgm  time="1000"  ]
[jump  storage="title_screen.ks"  target=""  ]
*otetsuki

[cm  ]
[stopbgm  time="1000"  ]
[playbgm  volume="20"  time="1000"  loop="false"  storage="呪いの旋律.mp3"  ]
[tb_ptext_show  x="374"  y="223"  size="40"  color="0xfffcfc"  time="1000"  text="早すぎた‥ゲームオーバー"  anim="false"  face="fantasy"  edge="0xeb1111"  shadow="undefined"  ]
[wait  time="3000"  ]
[tb_ptext_hide  time="1000"  ]
[chara_hide_all  time="1"  wait="true"  ]
[stopbgm  time="100"  ]
[jump  storage="title_screen.ks"  target=""  ]
*clear

[cm  ]
[wait  time="1000"  ]
[tb_start_tyrano_code]
[wait_cancel]
[_tb_end_tyrano_code]

[chara_hide_all  time="0"  wait="true"  ]
[playbgm  volume="40"  time="1000"  loop="false"  storage="時代劇演出2.mp3"  ]
[tb_image_show  time="1000"  name="img_64"  storage="default/無題323_20260814202136.PNG"  width="640"  height="480"  x="310"  y="150"  _clickable_img=""  ]
[tb_image_hide  time="1000"  ]
[playbgm  volume="20"  time="1000"  loop="true"  storage="Happy_Go_Whistle!.mp3"  ]
[chara_show  name="メイド"  time="10"  wait="true"  left=""  top=""  width="1280"  height="720"  reflect="false"  storage="chara/1/メイド.png"  ]
[chara_show  name="坊っちゃま"  time="10"  wait="true"  storage="chara/2/坊っちゃま.png"  width="1280"  height="720"  left=""  top=""  reflect="false"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
#メイド
私の目の前でケーキを食べようなんて１００年早いです[l][p]
[_tb_end_text]

[tb_hide_message_window  ]
[tb_ptext_show  x="500"  y="207"  size="40"  color="0xfffcfc"  time="1000"  text="早撃ち成功！"  anim="false"  face="fantasy"  edge="0xeb1111"  shadow="undefined"  ]
[wait  time="3000"  ]
[tb_ptext_hide  time="1000"  ]
[tb_ptext_show  x="493"  y="221"  size="40"  color="0xfffcfc"  time="1000"  text="ゲームクリア"  anim="false"  face="fantasy"  edge="0xeb1111"  shadow="undefined"  ]
[wait  time="3000"  ]
[tb_ptext_hide  time="1000"  ]
[chara_hide_all  time="1"  wait="true"  ]
[stopbgm  time="100"  ]
[jump  storage="title_screen.ks"  target=""  ]
[iscript]
[endscript]

[bg  storage="room.jpg"  time="1000"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
#ガイド
こんにちは[p]
これは新しいプロジェクトです[p]
ドラッグ＆ドロップして要素を追加してください[p]
[_tb_end_text]

[s  ]
