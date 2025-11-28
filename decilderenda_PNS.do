/* Separatrizes de renda per capita */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013.dta"

drop if autoav==.

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_decil.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_decil.dta"

svyset UPA_PNS [pweight=v0029], strata(v0024) vce(linearized) singleunit(certainty)


centile rend_pc, centile(10(10)90)

centile rend_pc, centile(25(25)75)

centile rend_pc, centile(20(20)80)

/* Décimos, Quartos e Quintos de renda */

gen decirendpc = 0 if rend_pc==0
replace decirendpc = 1 if rend_pc>0 & rend_pc<=47.5
replace decirendpc = 2 if rend_pc>47.5 & rend_pc<= 137
replace decirendpc = 3 if rend_pc>137 & rend_pc<= 223.3333
replace decirendpc = 4 if rend_pc> 233.3333 & rend_pc<=300
replace decirendpc = 5 if rend_pc> 300 & rend_pc<=380
replace decirendpc = 6 if rend_pc> 380 & rend_pc<=575
replace decirendpc = 7 if rend_pc> 575 & rend_pc<=800
replace decirendpc = 8 if rend_pc> 800 & rend_pc<=1500
replace decirendpc = 9 if rend_pc> 1500



gen quartrendpc = 1 if rend_pc<=100
replace quartrendpc = 2 if rend_pc>100 & rend_pc<= 300
replace quartrendpc = 3 if rend_pc>300 & rend_pc<= 678
replace quartrendpc = 4 if rend_pc> 678

gen quintrendpc = 1 if rend_pc<=47.5
replace quintrendpc = 2 if rend_pc>47.5 & rend_pc<= 223.333
replace quintrendpc = 3 if rend_pc>223.3333 & rend_pc<=380
replace quintrendpc = 4 if rend_pc> 380 & rend_pc<=800
replace quintrendpc = 5 if rend_pc> 800

tab autoav quartrendpc

svy: tab autoav quartrendpc

tab autoav quintrendpc

svy: tab autoav quintrendpc

/* Regiao com DF separado */

/* UF e Regiao */

gen uf=v0001
gen regiao=1 if (30<=uf & uf<=39) /* SE */
replace regiao=2 if (40<=uf & uf<=49)  /* SU */
replace regiao=3 if (20<=uf & uf<=29)  /* NE */
replace regiao=4 if (10<=uf & uf<=19) /* NO */
replace regiao=5 if (50<=uf & uf<=52) /* CO */
replace regiao=6 if uf==53 /* DF */

label define regiao 1 "Sudeste" 2 "Sul" 3 "Nordeste" 4 "Norte" 5 "Centro-Oeste" 6 "Distrito Federal"
label values regiao regiao

gen SE=1 if regiao==1
replace SE=0 if regiao~=1

gen SU=1 if regiao==2
replace SU=0 if regiao~=2

gen NE=1 if regiao==3
replace NE=0 if regiao~=3

gen NO=1 if regiao==4
replace NO=0 if regiao~=4

gen CO=1 if regiao==5
replace CO=0 if regiao~=5

gen DF=1 if regiao==6
replace DF=0 if regiao~=6

/* Faixas etárias */

gen etaria=1 if (idade>=18 & idade<25)
replace etaria=2 if (idade>=25 & idade<30)
replace etaria=3 if (idade>=30 & idade<35)
replace etaria=4 if (idade>=35 & idade<45)
replace etaria=5 if (idade>=45 & idade<55)
replace etaria=6 if (idade>=55 & idade<65)
replace etaria=7 if (idade>=65 & idade<75)
replace etaria=8 if idade>=75

label define etaria 1 "18 a 24 anos" 2 "25 a 29 anos" 3 "30 a 34 anos" 4 "35 a 44 anos" 5 "45 a 54 anos" 6 "55 a 64 anos" 7 "65 a 74 anos" 8 "75 anos ou mais"
label values etaria etaria

/* Categoria binária */

gen saudavel=1 if autoav==5 | autoav==4
replace saudavel=0 if autoav==1 | autoav==2 | autoav==3

/* Co-morbidades */

gen comorb=diab+hipten+coles+card+avc+asma+reum+inrenal+dpoc+cancer+outcron 

tab diab
tab hipten
tab coles 
tab card
tab avc
tab asma
tab reum
tab inrenal
tab dpoc
tab cancer
tab outcron

tab comorb autoav

tab comorb autoav if autoav==4 | autoav==5

gen comorb2=0 if comorb==0
replace comorb2=1 if comorb==1
replace comorb2=2 if comorb==2
replace comorb2=3 if (comorb>=3 & comorb<=11)

/* Peso, altura, circunferência da cintura, IMC */

gen kg1=w00101
gen kg2=w00102
gen kgfinal=w00103

gen alt1=w00201
gen alt2=w00202
gen altfinal=w00203

gen altura1=w00201/100
gen altura2=w00202/100
gen alturafinal=w00203/100

gen cintura1=w00301
gen cintura2=w00302
gen cinturafinal=w00303

gen imc1=kg1/(altura1^2)
gen imc2=kg2/(altura2^2)
gen imcfinal=kgfinal/(alturafinal^2)

gen catimc1=0 if imc1<18.5
replace catimc1=1 if (imc1>=18.5 & imc1<25)
replace catimc1=2 if (imc1>=25 & imc1<30)
replace catimc1=3 if (imc1>=30 & imc1<=72.3)

gen catimc2=0 if imc2<18.5
replace catimc2=1 if (imc2>=18.5 & imc2<25)
replace catimc2=2 if (imc2>=25 & imc2<30)
replace catimc2=3 if (imc2>=30 & imc2<=74.7)

gen catimcfinal=0 if imcfinal<18.5
replace catimcfinal=1 if (imcfinal>=18.5 & imcfinal<25)
replace catimcfinal=2 if (imcfinal>=25 & imcfinal<30)
replace catimcfinal=3 if (imcfinal>=30 & imcfinal<=64.6)

gen catimcfinal2=1 if catimcfinal==0 | catimcfinal==1
replace catimcfinal2=2 if catimcfinal==2
replace catimcfinal2=3 if catimcfinal==3

label define catimcfinal 0 "Déficit de peso" 1 "Peso normal" 2 "Excesso de peso" 3 "Obesidade" 
label values catimcfinal catimcfinal


label define catimcfinal2 1 "Peso normal" 2 "Excesso de peso" 3 "Obesidade" 
label values catimcfinal2 catimcfinal2

gen 

/* Tabelas Descritivas */

tab autoav
svy: tab autoav

tab autoav regiao
svy: tab autoav regiao

tab regiao autoav
svy: tab regiao autoav

tab autoav sexo
svy: tab autoav sexo

tab autoav etaria
svy: tab autoav etaria

tab etaria autoav
svy: tab etaria autoav

tab autoav etaria if sexo==0 /* homem */
svy: tab autoav etaria if sexo==0 /* homem */

tab etaria autoav if sexo==0 /* homem */
svy: tab etaria autoav if sexo==0 /* homem */

tab autoav etaria if sexo==1 /* mulher */
svy: tab autoav etaria if sexo==1 /* mulher */

tab etaria autoav if sexo==1 /* mulher */
svy: tab etaria autoav if sexo==1 /* mulher */

tab autoav branco
svy: tab autoav branco

tab autoav grauesc
svy: tab autoav grauesc

tab autoav grauesc
svy: tab autoav grauesc

tab grauesc autoav
svy: tab grauesc autoav

tab autoav grauesc if sexo==0
svy: tab autoav grauesc if sexo==0

tab grauesc autoav if sexo==0
svy: tab grauesc autoav if sexo==0

tab autoav grauesc if sexo==1
svy: tab autoav grauesc if sexo==1

tab grauesc autoav if sexo==1
svy: tab grauesc autoav if sexo==1

tab comorb2 autoav 
svy: tab comorb2 autoav 

tab comorb2 autoav if autoav==4 | autoav==5
svy: tab comorb2 autoav if autoav==4 | autoav==5

tab comorb autoav 
svy: tab comorb autoav 

tab comorb autoav if autoav==4 | autoav==5
svy: tab comorb autoav if autoav==4 | autoav==5

tab autoav catimcfinal
svy: tab autoav catimcfinal

tab comorb saudavel
svy: tab comorb saudavel

tab comorb2 saudavel
svy: tab comorb2 saudavel

tab catimcfinal saudavel
svy: tab catimcfinal saudavel

tab catimcfinal2 saudavel
svy: tab catimcfinal2 saudavel

 svy: tab autoav branco if sexo==0
 
  svy: tab autoav branco if sexo==1

/* Modelo logit */

ologit autoav comorb2 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit autoav comorb2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit autoav comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

svy: ologit autoav comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO

svy: ologit autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO

ologit catimcfinal2 comorb2 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit catimcfinal2 comorb2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit catimcfinal2 comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

svy: ologit catimcfinal2 comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO

svy: ologit catimcfinal2 IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO

ologit catimcfinal comorb2 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit catimcfinal comorb2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit catimcfinal comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

svy: ologit catimcfinal comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO

svy: ologit catimcfinal IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO

ologit catimcfinal IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

brant

gologit2 catimcfinal IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit catimcfinal2 IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

brant

gologit2 catimcfinal2 IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

ologit autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

brant

gologit2 autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

logit saudavel IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

svy: logit saudavel IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO

ologit autoav comorb2 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit autoav comorb2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit autoav comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

svy: ologit autoav comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, or

svy: ologit autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, or

ologit catimcfinal2 comorb2 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit catimcfinal2 comorb2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit catimcfinal2 comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

svy: ologit catimcfinal2 comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, or

svy: ologit catimcfinal2 IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, or

ologit catimcfinal comorb2 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit catimcfinal comorb2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit catimcfinal comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

svy: ologit catimcfinal comorb2 difloc malsono cansaco depress tmental freqdoce freqrefri sal freqalcool freqexerc fumo idade sexo branco ln_rendpc grauesc DF SU NE NO CO, or

svy: ologit catimcfinal IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, or

ologit catimcfinal IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

brant

gologit2 catimcfinal IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit catimcfinal2 IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

brant

gologit2 catimcfinal2 IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

brant

gologit2 autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

logit saudavel IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

svy: logit saudavel IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc DF SU NE NO CO, or

/* Correção do IEV */

/* Consumo de alcool */

gen freqalcool2=freqalcool if freqalcool==1 | freqalcool==2 | freqalcool==3
replace freqalcool2=0 if p027==1 | p027==2 | freqalcool==0

gen c_alcool=1 if freqalcool2==1 | freqalcool2==2 | freqalcool2==3
replace c_alcool=0 if freqalcool2==0

/* Exercício Físico */

gen freqexerc2=freqexerc if freqexerc==1 | freqexerc==2 | freqexerc==3
replace freqexerc2=0 if p034==2 | freqexerc==0

gen p_exerc=1 if freqexerc2==1 | freqexerc2==2 | freqexerc2==3
replace p_exerc=0 if freqexerc2==0

mca fumo2 freqalcool2 freqexerc2

predict EV2raw
egen EV2min=min(EV2raw)
egen EV2max=max(EV2raw)
gen IEV2=(EV2raw-EV2min)+1
sum IEV2

/* Modelo com IEV corrigido */

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust)

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) 

brant

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) 


ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or


gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc DF SU NE NO CO, vce(robust) or


logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust)

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) 

brant

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) 

logit saudavel IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust)or

ologit autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) or 

gologit2 autoav IDC3 IBE2 IHA IEV2 idade sexo branco ln_rendpc grauesc imcfinal DF SU NE NO CO, vce(robust) or


/* IMC passado */

/* pergunta do peso aos 20 anos feita apenas para individuos com mais de 30 anos */
/* Dados apenas para individuos que lembravam do peso aprox aos 20 anos */

gen kg20=p00301

gen imc20=kg20/(alturafinal^2)

gen catimc20=0 if imc20<18.5
replace catimc20=1 if (imc20>=18.5 & imc20<25)
replace catimc20=2 if (imc20>=25 & imc20<30)
replace catimc20=3 if (imc20>=30 & imc20<=75)

gen catimc202=1 if catimc20==0 | catimc20==1
replace catimc202=2 if catimc20==2
replace catimc202=3 if catimc20==3

label define catimc20 0 "Déficit de peso" 1 "Peso normal" 2 "Excesso de peso" 3 "Obesidade" 
label values catimc20 catimc20


label define catimc202 1 "Peso normal" 2 "Excesso de peso" 3 "Obesidade" 
label values catimc202 catimc202

/* Variacao do IMC atual em relação ao IMC aprox aos 20 anos */
/* Forma de controlar ganho de peso ao longo tempo */

gen varimc=imcfinal-imc20

/* fumo passado */

gen fumo_past=1 if p052==1 | p052==2
replace fumo_past=0 if p052==3

/* idade que começou a fuma e beber */

gen idadefumo=p053 
gen tempo_fumo=idade-idadefumo

gen idadealcool=p031
gen tempoalcool=idade-idadealcool

save, replace
