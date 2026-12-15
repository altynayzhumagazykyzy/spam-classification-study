# EDA summary

|                    |    sms |    enron |
|:-------------------|-------:|---------:|
| messages           | 5574   | 33716    |
| ham                | 4827   | 16545    |
| spam               |  747   | 17171    |
| spam_pct           |   13.4 |    50.93 |
| exact_duplicates   |  403   |  3222    |
| unique_after_dedup | 5171   | 30494    |
| median_chars_ham   |   52   |   804    |
| median_chars_spam  |  149   |   658    |
| median_words_ham   |   11   |   176    |
| median_words_spam  |   25   |   138    |

## Examples

- **sms / spam:** "Free entry in 2 a wkly comp to win FA Cup final tkts 21st May 2005. Text FA to 87121 to receive entry question(std txt rate)T&C's apply 08452810075over18's"
- **sms / spam:** "FreeMsg Hey there darling it's been 3 week's now and no word back! I'd like some fun you up for it still? Tb ok! XxX std chgs to send, £1.50 to rcv"
- **sms / spam:** 'WINNER!! As a valued network customer you have been selected to receivea £900 prize reward! To claim call 09061701461. Claim code KL341. Valid 12 hours only.'
- **sms / ham:** 'Go until jurong point, crazy.. Available only in bugis n great world la e buffet... Cine there got amore wat...'
- **sms / ham:** 'Ok lar... Joking wif u oni...'
- **sms / ham:** 'U dun say so early hor... U c already then say...'
- **enron / spam:** 'Subject: dobmeos with hgh my energy level has gone up ! stukm\nintroducing\ndoctor - formulated\nhgh\nhuman growth hormone - also called hgh\nis referred to in medic'
- **enron / spam:** 'Subject: your prescription is ready . . oxwq s f e\nlow cost prescription medications\nsoma , ultram , adipex , vicodin many more\nprescribed online and shipped\nov'
- **enron / spam:** 'Subject: get that new car 8434\npeople nowthe weather or climate in any particular environment can change and affect what people eat and how much of it they are'
- **enron / ham:** 'Subject: christmas tree farm pictures'
- **enron / ham:** 'Subject: vastar resources , inc .\ngary , production from the high island larger block a - 1 # 2 commenced on\nsaturday at 2 : 00 p . m . at about 6 , 500 gross .'
- **enron / ham:** 'Subject: calpine daily gas nomination\n- calpine daily gas nomination 1 . doc'
