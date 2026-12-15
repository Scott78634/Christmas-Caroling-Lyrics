// #import "CarolLyricsStyle.typ": *

// Single-column layout on half-Letter pages (5.5 x 8.5 in).
// Imposed two-up on Letter, the text prints at its true size: 14pt.
// (The old two-column Letter layout shrank to about 9pt in the booklet.)
//
// Each song starts on a new page (Hark shares with We Wish You). Two-page
// songs start on a left page, so nobody turns a page in the middle of a song.

#let body-size = 14pt

#set page(
  width: 5.5in,
  height: 8.5in,
  margin: (x: 0.45in, top: 0.45in, bottom: 0.6in),
  footer: context align(center, text(size: 9pt)[#counter(page).display()]),
)

#set text(
  font: "Noto Sans",
  size: body-size,
  hyphenate: false,
)
#set par(leading: 0.5em)

// Style for Song Titles
#show heading.where(level: 1): it => block(sticky: true, width: 100%, above: 1.4em, below: 0.9em)[
  #set align(center)
  #set text(weight: "bold", size: 1.3em)
  #upper(it.body)
]
#show heading.where(level: 2): it => block(sticky: true, above: 0.8em, below: 0.5em, text(size: 1em, it.body))

// Style for Verse numbers/labels. A verse never splits across pages.
#let verse(num, body) = block(breakable: false, below: 1em,
  grid(
    columns: (1.4em, 1fr),
    gutter: 0.4em,
    strong[#num.], body
  )
)

// Chorus styling
#let chorus(body) = block(breakable: false, below: 1em,
  pad(left: 1.8em)[
    #set text(style: "italic")
    #body
  ]
)

// --- CAROL CONTENT STARTS HERE ---

#heading(outlined: false)[Index]

// Page numbers are looked up automatically, so the index stays right when songs move.
#context {
  for h in query(heading.where(level: 1, outlined: true)) [
    #counter(page).at(h.location()).first() #h.body

  ]
}


#pagebreak(weak: true)
= Away In A Manger
// Author unknown
// Print Song Lyrics
// Listen on YouTube Music (LiveWireWorship)

#verse(1)[
Away in a manger, \
no crib for his bed, \
The little Lord Jesus \
laid down his sweet head. \
The stars in the sky \
looked down where he lay, \
The little Lord Jesus \
asleep on the hay. \
]

#verse(2)[
The cattle are lowing, \
the baby awakes, \
But little Lord Jesus \
no crying he makes. \
I love thee, Lord Jesus! \
Look down from the sky, \
And stay by my cradle \
’til morning is nigh. \
]

#verse(3)[
Be near me, Lord Jesus, \
I ask thee to stay \
close by me forever \
And love me I pray. \
Bless all the dear children \
In thy tender care \
And fit us for heaven \
To live with thee there. \
]

// *  *  *


// Copied from: Away in a Manger lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/AwayInAManger.html>





#pagebreak(weak: true)
= Deck The Halls
// Author unknown
// Print Song Lyrics
// Listen on YouTube Music (Studio Musicians)

#verse(1)[
Deck the halls with boughs of holly,\
Fa la la la la, la la la la\
Tis the season to be jolly,\
Fa la la la la, la la la la\
Don we now our gay apparel,\
Fa la la, la la la, la la la\
Troll the ancient Yuletide carol,\
Fa la la la la, la la la la\
]

#verse(2)[
See the blazing Yule before us,\
Fa la la la la, la la la la\
Strike the harp and join the chorus,\
Fa la la la la, la la la la\
Follow me in merry measure,\
Fa la la la la, la la la la\
While I tell of Yuletide treasure,\
Fa la la la la, la la la la\
]

#verse(3)[
Fast away the old year passes,\
Fa la la la la, la la la la\
Hail the new, ye lads and lasses,\
Fa la la la la, la la la la\
Sing we joyous, all together,\
Fa la la la la, la la la la\
Heedless of the wind and weather,\
Fa la la la la, la la la la\
]

// Copied from: Deck the Halls lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/DeckTheHalls.html>



#pagebreak(weak: true)
= O Come All Ye Faithful
// From "Adeste Fidelis"
// Attributed to John Francis Wade, additional stanzas attributed to Abbé Étienne Jean François Borderies
// English Translations by Frederick Oakeley and William Thomas Brooks
// Print Song Lyrics

#verse(1)[
O come, all ye faithful, \
Joyful and triumphant, \
O come ye, O come ye, to Bethlehem. \
Come and behold Him, \
Born the King of angels; \
]

== Chorus
#chorus[
O come, let us adore Him, \
O come, let us adore Him, \
O come, let us adore Him, Christ the Lord. \
]

/*
#verse(1)[
God of God, \
Light of Light, \
Lo, He abhors not the Virgin's womb; \
Very God, \
Begotten not created; \
]

Chorus \

#verse(1)[
See how the shepherds, \
Summoned to His cradle, \
Leaving their flocks, draw nigh to gaze; \
We too will thither \
Bend our joyful footsteps; \
]

Chorus \

#verse(1)[
Lo! star-led chieftains, \
Magi, Christ adoring, \
Offer Him incense, gold, and myrrh; \
We to the Christ Child \
Bring our hearts' oblations. \
]

Chorus \

#verse(1)[
Child, for us sinners \
Poor and in the manger, \
We would embrace Thee, with love and awe; \
Who would not love Thee, \
Loving us so dearly? \
]

Chorus \

#verse(1)[
There shall we see Him, \
His Eternal Father's \
Everlasting Brightness now veiled under flesh; \
We find there, \
A Babe in infant clothing; \
]

Chorus \
*/


#verse(2)[
Sing, choirs of angels, \
Sing in exultation; \
Sing, all ye citizens of heaven above! \
Glory to God \
In the highest; \
]

(Chorus) \

#verse(3)[
Yea, Lord, we greet Thee, \
Born this happy morning; \
Jesus, to Thee be glory given; \
Word of the Father, \
Now in flesh appearing. \
]

(Chorus) \

// *  *  *

// Copied from: O Come All Ye Faithful lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/OComeAllYeFaithful.html>



#pagebreak(weak: true)
= Silent Night
// Lyrics by Jospeh Mohr, music by Franz Gruber
// Print Song Lyrics

#verse(1)[
Silent night, holy night, \
All is calm, all is bright \
Round yon virgin mother and child. \
Holy infant so tender and mild, \
Sleep in heavenly peace. \
Sleep in heavenly peace. \
]

#verse(2)[
Silent night, holy night, \
Shepherds quake at the sight, \
Glories stream from heaven afar, \
Heavenly hosts sing alleluia; \
Christ the Savior, is born! \
Christ the Savior, is born! \
]

#verse(3)[
Silent night, holy night, \
Son of God, love's pure light \
Radiant beams from thy holy face, \
With the dawn of redeeming grace, \
Jesus, Lord, at thy birth. \
Jesus, Lord, at thy birth. \
]

// *  *  *

// Copied from: Silent Night lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/SilentNight.html>



#pagebreak(weak: true)
= We Wish You A Merry Christmas
// Author unknown
// Print Song Lyrics

We wish you a Merry Christmas, \
We wish you a Merry Christmas, \
We wish you a Merry Christmas and a Happy New Year. \

Good tidings we bring \
To you and your kin, \
Good tidings for Christmas and a Happy New Year. \

We wish you a Merry Christmas, \
We wish you a Merry Christmas, \
We wish you a Merry Christmas and a Happy New Year. \

// *  *  *


// Copied from: We Wish You A Merry Christmas lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/WeWishYouAMerryChristmas.html>







= Hark the Herald Angels Sing
// By Charles Wesley, George Whitefield and Felix Mendelssohn
// Print Song Lyrics
// Listen on YouTube Music (The Blenders)

#verse(1)[
Hark, the herald Angels sing, \
Glory to the newborn King! \
Peace on earth and mercy mild, \
God and sinners reconciled! \
Joyful, all ye nations rise, \
Join the triumph of the skies, \
With the angelic host proclaim, \
Christ is born in Bethlehem! \
Hark, the herald Angels sing, \
Glory to the newborn King! \
]

#verse(2)[
Christ, by highest Heav'n adored, \
Christ, the everlasting Lord! \
Late in time behold Him come, \
Offspring of the Virgin's womb. \
Veiled in flesh the Godhead see; \
Hail th'incarnate Deity, \
Pleased as man with men to dwell, \
Jesus, our Emmanuel! \
Hark, the herald Angels sing, \
Glory to the newborn King! \
]

#verse(3)[
Hail the Heav'n-born Prince of peace, \
Hail the Sun of Righteousness! \
Light and life to all He brings, \
Risen with healing in His wings! \
Mild, He lays His glory by, \
Born that man no more may die, \
Born to raise the sons of earth, \
Born to give them second birth, \
Hark, the herald Angels sing, \
Glory to the newborn King! \
Hark, the herald Angels sing, \
Glory to the newborn King! (repeat)\
]

// *  *  *
// Share This Page


// Copied from: Hark the Herald Angels Sing lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/HarkTheHeraldAngelsSing.html>






#pagebreak(weak: true)
= Joy To The World
// Lyrics by Isaac Watts, music by George Handel, Arranged by Lowell Mason
// Print Song Lyrics
// Listen on YouTube Music (Faith Hill)

#verse(1)[
Joy to the world, the Lord is come, \
Let Earth receive her King, \
Let every heart prepare Him room, \
And heaven and nature sing, \
And heaven and nature sing, \
And heaven, and heaven, and nature sing. \
]

#verse(2)[
Joy to the earth, the Savior reigns, \
Let all their songs employ, \
While fields and floods, rocks, hills and plains, \
Repeat the sounding joy, \
Repeat the sounding joy, \
Repeat, repeat the sounding joy. \
]

#verse(3)[
No more let sins and sorrows grow, \
Nor thorns infest the ground; \
He comes to make His blessings flow \
Far as the curse is found, \
Far as the curse is found, \
Far as, far as the curse is found. \
]

#verse(4)[
He rules the world with truth and grace, \
And makes the nations prove, \
The glories of His righteousness, \
And wonders of His love, \
And wonders of His love, \
And wonders, wonders, of His love. \
]



// *  *  *


// Copied from: Joy To the World lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/JoyToTheWorld.html>







#pagebreak(weak: true)
= Jingle Bells
// By James Pierpont
// Print Song Lyrics

#verse(1)[
Dashing through the snow, in a one-horse open sleigh \
Over the fields we go, laughing all the way; \
Bells on bob-tail ring, making spirits bright \
What fun it is to ride and sing a sleighing song tonight \
]

== Chorus
#chorus[
Jingle bells, jingle bells, jingle all the way!\
O what fun it is to ride in a one-horse open sleigh!\
Jingle bells, jingle bells, jingle all the way!\
O what fun it is to ride in a one-horse open sleigh!\
]

/*
#verse(1)[
A day or two ago, I thought I'd take a ride \
And soon Miss Fanny Bright, was seated by my side; \
The horse was lean and lank, misfortune seemed his lot; \
He got into a drifted bank and there we got upsot \
]

Chorus \

#verse(1)[
A day or two ago, the story I must tell \
I went out on the snow, and on my back I fell; \
A gent was riding by, in a one-horse open sleigh \
He laughed as there I laid but quickly drove away \
]

Chorus \

#verse(1)[
Now the ground is white, go it while you're young \
Take the girls tonight, and sing this sleighing song; \
Just get a bob-tailed bay, two-forty as his speed \
Hitch him to an open sleigh and crack! you'll take the lead \
]

Chorus \
*/


// *  *  *

// Copied from: Jingle Bells lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/JingleBells.html>










#pagebreak(weak: true)
= God Rest Ye Merry Gentlemen
// Author unknown
// Print Song Lyrics
// Listen on YouTube Music (Charleene Closshey)

#verse(1)[
God rest you merry, gentlemen, \
Let nothing you dismay, \
Remember Christ our Savior \
Was born on Christmas Day; \
To save us all from Satan's power \
When we were gone astray. \
]

== Chorus
#chorus[
O tidings of comfort and joy, \
Comfort and joy, \
O tidings of comfort and joy! \
]

/*
#verse(2)[
In Bethlehem in Israel \
This blessed babe was born; \
And lay within a manger \
Upon this blessed morn; \
For which his mother Mary \
Did nothing, taking scorn. \
]

(Chorus) \
*/

#verse(2)[
From God our heavenly Father \
A blessed angel came; \
And unto certain shepherds \
Brought tidings of the same; \
How that in Bethlehem was born \
The Son of God by name. \
]

(Chorus) \

#pagebreak() // facing page
#verse(3)[
"Fear not," then said the angel, \
"Let nothing you affright; \
This day is born a Savior \
Of a pure virgin bright, \
To free all those who trust in Him \
From Satan's power and might." \
]

(Chorus) \

#verse(4)[
Now to the Lord sing praises, \
All you within this place, \
And with true love and brotherhood \
Each other now embrace; \
The holy tide of Christmas \
All other doth deface. \
]

(Chorus) x2\

// *  *  *

// Copied from: God Rest Ye Merry Gentlemen lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/GodRestYeMerryGentlemen.html>






#pagebreak(weak: true)
= O Little Town Of Bethlehem
// Lyrics by Phillips Brooks, music by Lewis RednerThe First Noel
// Author unknown
// Print Song Lyrics
// Listen on YouTube Music (Pepperdine Chamber Choir)

#verse(1)[
O little town of Bethlehem, \
How still we see thee lie! \
Above thy deep and dreamless sleep \
The silent stars go by; \
Yet in thy dark streets shineth \
The everlasting Light; \
The hopes and fears of all the years \
Are met in thee to-night. \
]

#verse(2)[
For Christ is born of Mary, \
And gathered all above, \
While mortals sleep, the angels keep \
Their watch of wondering love. \
O morning stars, together \
Proclaim the holy birth! \
And praises sing to God the King, \
And peace to men on earth. \
]


#pagebreak() // facing page
#verse(3)[
How silently, how silently, \
The wondrous gift is given! \
So God imparts to human hearts \
The blessings of his heaven. \
No ear may hear his coming, \
But in this world of sin, \
Where meek souls will receive him, still \
The dear Christ enters in. \
]



#verse(4)[
O holy Child of Bethlehem! \
Descend to us, we pray; \
Cast out our sin and enter in, \
Be born in us to-day. \
We hear the Christmas angels \
The great glad tidings tell; \
O come to us, abide with us, \
Our Lord Emmanuel! \
]

// *  *  *

// Copied from: O Little Town of Bethlehem lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/OLittleTownOfBethlehem.html>





#pagebreak(weak: true)
= The First Noel
// Author unknown
// Print Song Lyrics
// Listen on YouTube Music (Pepperdine Chamber Choir)

#verse(1)[
The first Noel, the angel did say, \
Was to certain poor shepherds in fields as they lay; \
In fields where they lay keeping their sheep, \
On a cold winter's night that was so deep. \
Noel, Noel, Noel, Noel, \
Born is the King of Israel. \
]


#verse(2)[
They looked up and saw a star \
Shining in the East, beyond them far; \
And to the earth it gave great light, \
And so it continued both day and night. \
Noel, Noel, Noel, Noel, \
Born is the King of Israel. \
]

#verse(3)[
And by the light of that same star, \
Three wise men came from country far; \
To seek for a King was their intent, \
And to follow the star wherever it went. \
Noel, Noel, Noel, Noel, \
Born is the King of Israel. \
]

#pagebreak() // facing page
#verse(4)[
This star drew nigh to the northwest, \
O'er Bethlehem it took its rest; \
And there it did both stop and stay, \
Right over the place where Jesus lay. \
Noel, Noel, Noel, Noel, \
Born is the King of Israel. \
]

#verse(5)[
Then entered in those wise men three, \
Full reverently upon their knee; \
And offered there in his presence, \
Their gold, and myrrh, and frankincense. \
Noel, Noel, Noel, Noel, \
Born is the King of Israel. \
]

// *  *  *

// Copied from: The First Noel lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/TheFirstNoel.html> on earth.






#pagebreak(weak: true)
= Angels We Have Heard On High
// Author unknown
// Print Song Lyrics
// Listen on YouTube Music (International Childrens' Choir)

#verse(1)[
Angels we have heard on high, \
Sweetly singing o’er the plains, \
And the mountains in reply, \
Echoing their joyous strains. \
Gloria in excelsis Deo. \
Gloria in excelsis Deo. \
]

#verse(2)[
Shepherds, why this jubilee? \
Why your joyous songs prolong? \
What the gladsome tidings be \
Which inspire your heav'nly song? \
Gloria in excelsis Deo. \
Gloria in excelsis Deo. \
]

#verse(3)[
Come to Bethlehem and see \
Him whose birth the angels sing; \
Come, adore on bended knee \
Christ the Lord, the newborn King. \
Gloria in excelsis Deo. \
Gloria in excelsis Deo. \
]

#verse(4)[
See Him in a manger laid, \
Whom the choirs of angels praise; \
Mary, Joseph, lend your aid, \
While our hearts in love we raise. \
Gloria in excelsis Deo. \
Gloria in excelsis Deo. \
]

// *  *  *

// Copied from: Angels We Have Heard On High lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/AngelsWeHaveHeardOnHigh.html>





/*

= I Want a Hippopotamus for Christmas
// By John Rox
// Print Song Lyrics
// Listen on YouTube Music (Gayla Peevey)

#verse(1)[
I want a hippopotamus for Christmas, \
Only a hippopotamus will do. \
Don't want a doll, no dinky Tinkertoy, \
I want a hippopotamus to play with and enjoy! \
]

#verse(2)[
I want a hippopotamus for Christmas, \
I don't think Santa Claus will mind, do you? \
He won't have to use our dirty chimney flue, \
Just bring him through the front door, \
That's the easy thing to do! \
]

#verse(3)[
I can see me now on Christmas morning, \
Creeping down the stairs. \
Oh, what joy and what surprise, \
When I open up my eyes, \
To see a hippo hero standing there! \
]

#verse(4)[
I want a hippopotamus for Christmas, \
Only a hippopotamus will do. \
No crocodiles, no rhinoceroseses, \
I only like hippopotamuseses, \
And hippopotamuses like me too! \
]

#verse(5)[
Mom says the hippo would eat me up but then, \
Teacher says a hippo is a vegetarian. \
There's lots of room for him in our two car garage, \
I'd feed him there and wash him there, \
And give him his massage. \
]

#verse(6)[
I can see me now on Christmas morning, \
Creeping down the stairs. \
Oh, what joy and what surprise, \
When I open up my eyes, \
To see a hippo hero standing there! \
]

#verse(7)[
I want a hippopotamus for Christmas \
Only a hippopotamus will do. \
No crocodiles, or rhinoceroseses, \
I only like hippopotamuses, \
And hippopotamuses like me too! \
]

// *  *  *

// Copied from: I Want a Hippopotamus for Christmas lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/IWantAHippopotamusForChristmas.html>

*/




#pagebreak(weak: true)
= What Child Is This?
// By William Chatterton Dix, sung to the tune of "Greensleeves"
// Print Song Lyrics

#verse(1)[
What Child is this who laid to rest, \
On Mary's lap is sleeping? \
Whom angels greet with anthems sweet, \
While shepherds watch are keeping? \
This, this is Christ the King, \
Whom shepherds guard and angels sing: \
Haste, haste to bring Him laud, \
The Babe, the Son of Mary. \
]

#verse(2)[
Why lies He in such mean estate \
Where ox and ass are feeding? \
Good Christians, fear, for sinners here \
The silent Word is pleading. \
Nails, spear shall pierce Him through, \
The cross be borne for me, for you. \
Hail, hail the Word made flesh, \
The Babe, the Son of Mary. \
]

#verse(3)[
So bring Him incense, gold, and myrrh, \
Come, peasant, king, to own Him. \
The King of kings salvation brings, \
Let loving hearts enthrone Him. \
Raise, raise a song on high, \
The virgin sings her lullaby. \
Joy, joy for Christ is born, \
The Babe, the Son of Mary. \
]

// *  *  *

// Copied from: What Child Is This lyrics and   music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/WhatChildIsThis.html>











#pagebreak(weak: true)
= It Came Upon A Midnight Clear
// Lyrics by Edmund Sears, music by Richard Storrs Willis
// Print Song Lyrics
// Listen on YouTube Music (Meredith Andrews)

#verse(1)[
It came upon the midnight clear, \
That glorious song of old, \
From angels bending near the earth, \
To touch their harps of gold. \
Peace on the earth, good will to men, \
From heaven's all-gracious King. \
The world in solemn stillness lay, \
To hear the angels sing. \
]

#verse(2)[
Still through the cloven skies they come, \
With peaceful wings unfurled, \
And still their heavenly music floats \
O'er all the weary world; \
Above its sad and lowly plains, \
They bend on hovering wing, \
And ever o'er its Babel sounds \
The blessed angels sing. \
]

#pagebreak() // facing page
#verse(3)[
And ye, beneath life's crushing load, \
Whose forms are bending low, \
Who toil along the climbing way \
With painful steps and slow, \
Look now! for glad and golden hours \
Come swiftly on the wing. \
O rest beside the weary road, \
And hear the angels sing. \
]

#verse(4)[
For lo! The days are hastening on, \
By prophets seen of old, \
When with the ever-circling years, \
Shall come the time foretold. \
When the new heaven and earth shall own \
The Prince of Peace their King, \
And the whole world send back the song, \
Which now the angels sing. \
]

/*
Holy, holy. Holy, holy. Holy, holy. Holy, holy. \
Holy, holy. Holy, holy. Holy, holy. Holy, holy. \
*/



/*
Original Lyrics \

#verse(1)[
It came upon the midnight clear, \
That glorious song of old, \
From angels bending near the earth, \
To touch their harps of gold: \
"Peace on the earth, goodwill to men, \
From heaven's all-gracious King." \
The world in solemn stillness lay, \
To hear the angels sing. \
]

#verse(2)[
Still through the cloven skies they come, \
With peaceful wings unfurled, \
And still their heavenly music floats \
O'er all the weary world; \
Above its sad and lowly plains, \
They bend on hovering wing, \
And ever o'er its babel sounds \
The blessed angels sing. \
]

#verse(3)[
Yet with the woes of sin and strife \
The world has suffered long; \
Beneath the angel-strain have rolled \
Two thousand years of wrong; \
And man, at war with man, hears not \
The love-song which they bring; \
O hush the noise, ye men of strife, \
And hear the angels sing. \
]

#verse(4)[
And ye, beneath life's crushing load, \
Whose forms are bending low, \
Who toil along the climbing way \
With painful steps and slow, \
Look now! for glad and golden hours \
come swiftly on the wing. \
O rest beside the weary road, \
And hear the angels sing! \
]

#verse(5)[
For lo!, the days are hastening on, \
By prophet bards foretold, \
When with the ever-circling years \
Comes round the age of gold \
When peace shall over all the earth \
Its ancient splendors fling, \
And the whole world give back the song \
Which now the angels sing. \
]
*/


// *  *  *

// Copied from: It Came Upon a Midnight Clear lyrics and music from AltogetherChristmas.com - <https://www.altogetherchristmas.com/music/ItCameUponAMidnightClear.html>




