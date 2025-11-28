/* Base unificada */

clear all

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pns2013.dta"

/* Domicilio urbano ou rural */

gen urb=1 if v0026==1
replace urb=0 if v0026==2

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pns2013_autoav.dta"

clear all

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pns2013_autoav.dta"

/* Inserindo desenho amostral */

svyset UPA_PNS [pweight=v0029], strata(v0024) vce(linearized) singleunit(certainty)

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

/* Autoavaliacao de Saude */

/* Autoavaliação de saúde */ /* Todos os repondentes são maiores de 18 anos */

gen autoav=1 if n001==5 /* Muito ruim */
replace autoav=2 if n001==4 /* Ruim */
replace autoav=3 if n001==3 /* Regular */
replace autoav=4 if n001==2 /* Boa */
replace autoav=5 if n001==1 /* Muito boa */

gen autoavred=1 if autoav==1 | autoav==2
replace autoavred=2 if autoav==3
replace autoavred=3 if autoav==4 | autoav==5

label define autoav 1 "Muito Ruim" 2 "Ruim" 3 "Regular" 4 "Boa" 5 "Muito Boa"
label values autoav autoav

drop if autoav==.

/* Autoav binaria */
gen saudavel=1 if autoav==5 | autoav==4
replace saudavel=0 if autoav==1 | autoav==2 | autoav==3

/* Peso, altura, circunferência da cintura, IMC */

gen kg=w00103

gen alt=w00203

gen altura=w00203/100

gen cintura=w00303

gen imc=kg/(altura^2)

gen catimc=0 if imc<18.5
replace catimc=1 if (imc>=18.5 & imc<25)
replace catimc=2 if (imc>=25 & imc<30)
replace catimc=3 if (imc>=30 & imc<=64.6)

gen catimc2=1 if catimc==0 | catimc==1
replace catimc2=2 if catimc==2
replace catimc2=3 if catimc==3

label define catimc 0 "Déficit de peso" 1 "Peso normal" 2 "Excesso de peso" 3 "Obesidade" 
label values catimc catimc


label define catimc2 1 "Peso normal" 2 "Excesso de peso" 3 "Obesidade" 
label values catimc2 catimc2

gen imcquad=imc^2

/* pressao arterial */

gen pressao_s=w00407 /* sistolica */
gen pressao_d=w00408 /* diastolica */

/* Sexo */

gen sexo=0 if c006==1 /* Masculino */
replace sexo=1 if c006==2 /* Feminino */

label define sexo 0 "Homem" 1 "Mulher"
label values sexo sexo

/* Cor */

gen branco=1 if c009==1
replace branco=0 if c009==2 | c009==3 | c009==4 | c009==5

/* Idade */

gen idade=c008

gen idoso=1 if idade>=60 
replace idoso=0 if idade<60

gen crian=1 if idade<18
replace crian=0 if idade>=18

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

/* Plano de saude */

gen plano=1 if i001==1
replace plano=0 if i001==2 

/* Escolaridade */

gen curso=d009
gen concluiu=d014 /* 1=sim 2=nao */

gen grauesc=0 if curso==1 | curso==2 | d008==2 /* sem escolaridade */
replace grauesc=1 if curso==3 & concluiu==2 | curso==4 & concluiu==2 | curso==5 & concluiu==2 | curso==6 & concluiu==2 /* fund. incomp */
replace grauesc=2 if curso==3 & concluiu==1 | curso==4 & concluiu==1 | curso==5 & concluiu==1 | curso==6 & concluiu==1 /* fund. comp */
replace grauesc=3 if curso==7 & concluiu==2 | curso==8 & concluiu==2 | curso==9 & concluiu==2 /* medio incomp */
replace grauesc=4 if curso==7 & concluiu==1 | curso==8 & concluiu==1 | curso==9 & concluiu==1 /* medio comp */
replace grauesc=5 if curso==10 & concluiu==2 /* superior incomp */
replace grauesc=6 if curso==10 & concluiu==1 | curso==11 | curso==12 /* superior comp */

/* Dificuldade de locomoção */

gen difloc=n003 /* Sem dificuldade = 1; Dificuldade leve = 2; Dificuldade média = 3; Dificuldade Alta = 4; Incapaz = 5 */

/* Sono */

/* Nas ultimas duas semanas qual foi a frequencia de problemas no sono durante a noite */

gen malsono=0 if n010==1 /* Nenhum dia */
replace malsono=1 if n010==2 /* Menos da metade dos dias */
replace malsono=2 if n010==3 /* Mais da metade dos dias */
replace malsono=3 if n010==4 /* Quase todos os dias */

/* Nas ultimas ultimas duas semana qual foi a frequencia de problemas por não  estar descansado durante o dia */

gen cansaco=0 if n011==1 /* Nenhum dia */
replace cansaco=1 if n011==2 /* Menos da metade dos dias */
replace cansaco=2 if n011==3 /* Mais da metade dos dias */
replace cansaco=3 if n011==4 /* Quase todos os dias */

/* Diagnóstico de doenças crônicas */

/* 1 = Ja teve diagnóstico */
/* 0 = Nunca teve diagnóstico */

/* Diabetes */

gen diab=1 if q030==1 | q030==2 
replace diab=0 if q030==3 

/* Hipertensão */
gen hipten=1 if q002==1 | q002==2 
replace hipten=0 if q002==3 

/* Colesterol Alto */

gen coles=1 if q060==1 
replace coles=0 if q060==2 

/* Doença Cardíaca */

gen card=1 if q063==1
replace card=0 if q063==2

/* AVC */

gen avc=1 if q068==1
replace avc=0 if q068==2

/* Asma */

gen asma=1 if q074==1
replace asma=0 if q074==2

/* Artrite ou Reumatismo */

gen reum=1 if q079==1
replace reum=0 if q079==2

/* Disturbio osteomuscular relacionado ao trabalho */

gen dort=1 if q088==1
replace dort=0 if q088==2

/* Doença Pulmonar Cronica */

gen dpoc=1 if q116==1
replace dpoc=0 if q116==2

/* Cancer */

gen cancer=1 if q120==1
replace cancer=0 if q120==2

/* Insuficiencia Renal Cronica */

gen inrenal=1 if q124==1
replace inrenal=0 if q124==2

/* Saúde Mental */

/* Depressão */

gen depress=1 if q092==1
replace depress=0 if q092==2

/* Outros transtornos mentais (esquizofrenia, psicose, bipolar, TOC, etc.) */

gen tmental=1 if q110==1
replace tmental=0 if q110==2

/* Outra doença cronica ou de longa duração */

gen outcron=1 if q128==1
replace outcron=0 if q128==2

/* Co-morbidades */

gen comorb=diab+hipten+coles+card+avc+asma+reum+inrenal+dpoc+cancer+outcron 

gen comorb2=0 if comorb==0
replace comorb2=1 if comorb==1
replace comorb2=2 if comorb==2
replace comorb2=3 if (comorb>=3 & comorb<=11)

/* Alimentação */

/* Pradozinar na mesma frequencia habitos alimentares, atividade física e alcolismo
: 0=Nenhum dia; 1=Menos da metade dos dias(1,2,3); 2=Mais da metade dos dias(4,5,6); 
3=Todos os dias(7) */

gen salada=p007 /* Consumo de salada crua por semana */
gen freqsalad=0 if salada==0
replace freqsalad=1 if salada==1 | salada==2 | salada==3
replace freqsalad=2 if salada==4 | salada==5 | salada==6
replace freqsalad=3 if salada==7

gen legume=p009 /* Consumo de legumes cozidos por semana */
gen freqlegu=0 if legume==0
replace freqlegu=1 if legume==1 | legume==2 | legume==3
replace freqlegu=2 if legume==4 | legume==5 | legume==6
replace freqlegu=3 if legume==7

gen carne=p011 /* Consumo de carne vermelha por semana */
gen freqcarne=0 if carne==0
replace freqcarne=1 if carne==1 | carne==2 | carne==3
replace freqcarne=2 if carne==4 | carne==5 | carne==6
replace freqcarne=3 if carne==7

gen frango=p013 /* Consumo de frango por semana */
gen freqfran=0 if frango==0
replace freqfran=1 if frango==1 | frango==2 | frango==3
replace freqfran=2 if frango==4 | frango==5 | frango==6
replace freqfran=3 if frango==7

gen peixe=p015 /* Consumo de peixe por semana */
gen freqpeixe=0 if peixe==0
replace freqpeixe=1 if peixe==1 | peixe==2 | peixe==3
replace freqpeixe=2 if peixe==4 | peixe==5 | peixe==6
replace freqpeixe=3 if peixe==7

gen fruta=p018 /* Consumo de frutas por semana */
gen freqfrut=0 if fruta==0
replace freqfrut=1 if fruta==1 | fruta==2 | fruta==3
replace freqfrut=2 if fruta==4 | fruta==5 | fruta==6
replace freqfrut=3 if fruta==7

gen refri=p020 /* Consumo de refrigerante e suco artificial por semana */
gen freqrefri=0 if refri==0
replace freqrefri=1 if refri==1 | refri==2 | refri==3
replace freqrefri=2 if refri==4 | refri==5 | refri==6
replace freqrefri=3 if refri==7

gen doces=p025 /* Consumo de doces por semana */
gen freqdoce=0 if doces==0
replace freqdoce=1 if doces==1 | doces==2 | doces==3
replace freqdoce=2 if doces==4 | doces==5 | doces==6
replace freqdoce=3 if doces==7

/* Consumo de sal */

gen sal=1 if p02601==5 /* Muito baixo */
replace sal=2 if p02601==4 /* Baixo */
replace sal=3 if p02601==3 /* Adequado */
replace sal=4 if p02601==2 /* Alto */
replace sal=5 if p02601==1 /* Muito alto */


/* Atividade Física */

gen exerc=p035 /* Frequencia de atividade física semanal */
gen freqexerc=0 if exerc==0
replace freqexerc=1 if exerc==1 | exerc==2 | exerc==3
replace freqexerc=2 if exerc==4 | exerc==5 | exerc==6
replace freqexerc=3 if exerc==7

/* Exercício Físico */

gen freqexerc2=freqexerc if freqexerc==1 | freqexerc==2 | freqexerc==3
replace freqexerc2=0 if p034==2 | freqexerc==0

gen p_exerc=1 if freqexerc2==1 | freqexerc2==2 | freqexerc2==3
replace p_exerc=0 if freqexerc2==0


/* Horas de televisão assistidas por dia em media */

gen tv=0 if p045==8 /* Nao assiste */
replace tv=1 if p045==1 | p045==2 | p045==3 /* ve menos que 3 hrs */
replace tv=2 if p045==4 | p045==5 | p045==6 /* de 3 a 6 hrs (menos 6) */
replace tv=3 if p045==7 /* ve 6 hrs ou mais */

gen tv2=0 if tv==0
replace tv2=1 if tv==1
replace tv2=2 if tv==2 | tv==3

/* Consumo de Alcool e Tabaco */

gen alcool=p028 /* Consumo de bebiba alcoolica por semana */
gen freqalcool=0 if alcool==0
replace freqalcool=1 if alcool==1 | alcool==2 | alcool==3
replace freqalcool=2 if alcool==4 | alcool==5 | alcool==6
replace freqalcool=3 if alcool==7

/* Consumo de alcool */

gen freqalcool2=freqalcool if freqalcool==1 | freqalcool==2 | freqalcool==3
replace freqalcool2=0 if p027==1 | p027==2 | freqalcool==0

gen c_alcool=1 if freqalcool2==1 | freqalcool2==2 | freqalcool2==3
replace c_alcool=0 if freqalcool2==0

/* Consumo de tabaco */

gen fumo=0 if p052==3 /* Nunca fumei */
replace fumo=1 if p051==1 /* Ex-fumante */
replace fumo=2 if p050==2  /* Fuma menos que diariamente */
replace fumo=3 if p050==1 /* Fuma diariamente */

/* Fuma atualmente */

gen fumo2=1 if p050==1 | p050==2
replace fumo2=0 if p050==3

/* fumo passado */

gen fumo_past=1 if p052==1 | p052==2
replace fumo_past=0 if p052==3

/* idade que começou a fuma e beber */

gen idadefumo=p053 
gen tempo_fumo=idade-idadefumo

gen idadealcool=p031
gen tempoalcool=idade-idadealcool

/* renda domiciliar per capita */

gen rend_trab_prin=e01602
replace rend_trab_prin=0 if e01601==.

gen rend_trab_out=e01802
replace rend_trab_out=0 if e01801==.

gen rend_pensao=f00102
replace rend_pensao=0 if f001==2

gen rend_doacao=f00702
replace rend_doacao=0 if f007==2

gen rend_aluguel=f00802
replace rend_aluguel=0 if f008==2

gen rend_out=vdf00102
replace rend_out=0 if vdf001==2

gen rend_tot=rend_trab_prin+rend_trab_out+rend_pensao+rend_doacao+rend_aluguel+rend_out

gen rend_pc=rend_tot/c001

gen ln_rendpc=ln(rend_pc+1)

save, replace
