/* Instalar datazoom com a POF */

net from http://www.econ.puc-rio.br/datazoom/portugues

/* Abrindo a base */

db datazoom_pns

/* Ajuda */

help datazoom pof2008

/* Extraindo a base */

datazoom_pns, original(C:\PNS2013\Dados) saving(C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS) pes

/* Abrir dados */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013.dta"

/* Inserindo desenho amostral */

svyset UPA_PNS [pweight=v0029], strata(v0024) vce(linearized) singleunit(certainty)

tab c006

svy: tab c006

/* UF e Regiao */

gen uf=v0001
gen regiao=1 if (30<=uf & uf<=39) /* SE */
replace regiao=2 if (40<=uf & uf<=49)  /* SU */
replace regiao=3 if (20<=uf & uf<=29)  /* NE */
replace regiao=4 if (10<=uf & uf<=19) /* NO */
replace regiao=5 if (50<=uf & uf<=59) /* CO */

label define regiao 1 "Sudeste" 2 "Sul" 3 "Nordeste" 4 "Norte" 5 "Centro-Oeste"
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

/* Autoavaliação de saúde */ /* Todos os repondentes são maiores de 18 anos */

gen autoav=1 if n001==5 /* Muito ruim */
replace autoav=2 if n001==4 /* Ruim */
replace autoav=3 if n001==3 /* Regular */
replace autoav=4 if n001==2 /* Boa */
replace autoav=5 if n001==1 /* Muito boa */

gen autoavred=1 if autoav==1 | autoav==2
replace autoavred=2 if autoav==3
replace autoavred=3 if autoav==4 | autoav==5

gen sah=n001

label define autoav 1 "Muito Ruim" 2 "Ruim" 3 "Regular" 4 "Boa" 5 "Muito Boa"
label values autoav autoav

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

gen etaria=1 if idade<18
replace etaria=2 if idade>=18 & idade<60
replace etaria=3 if idade>=60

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

/* Estilo de Vida */

/* Peso e Altura */

gen kg=p00101 /* em kg */

gen altura=p00401 /* em cm */

gen imc=kg/(altura^2)

gen alt=altura/100

gen imc2=kg/(alt^2)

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

/* Consumo de Alcool e Tabaco */

gen alcool=p028 /* Consumo de bebiba alcoolica por semana */
gen freqalcool=0 if alcool==0
replace freqalcool=1 if alcool==1 | alcool==2 | alcool==3
replace freqalcool=2 if alcool==4 | alcool==5 | alcool==6
replace freqalcool=3 if alcool==7

/* Consumo de tabaco */

gen fumo=0 if p052==3 /* Nunca fumei */
replace fumo=1 if p051==1 /* Ex-fumante */
replace fumo=2 if p050==2  /* Fuma menos que diariamente */
replace fumo=3 if p050==1 /* Fuma diariamente */

/* Fuma atualmente */

gen fumo2=1 if p050==1 | p050==2
replace fumo2=0 if p050==3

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

/* Testes para inclusão de variáveis na MCA */

tab2 diab hipten coles card avc asma reum inrenal dpoc cancer outcron, chi2

tab2 malsono cansaco difloc depress tmental, chi2

tab2 freqrefri freqdoce sal, chi2

/* Indice de Doenças Crônicas (condensa informações sobre a presença 
de doenças crônicas) */

mca diab hipten coles card avc asma reum tmental inrenal dort depress dpoc cancer outcron

predict DCraw
egen DCmin=min(DCraw)
egen DCmax=max(DCraw)
gen IDC=(DCraw-DCmin)+1
sum IDC

/* IDC2 sem transtorno mental */

mca diab hipten coles card avc asma reum inrenal dort dpoc cancer outcron

predict DC2raw
egen DC2min=min(DC2raw)
egen DC2max=max(DC2raw)
gen IDC2=(DC2raw-DC2min)+1
sum IDC2

/* Quanto mais doenças diagnosticadas menor o IDC */

/* Maior explicação da inercia pelo indice em IDC2 */

/* IDC2 sem transtorno mental e sem dort */

mca diab hipten coles card avc asma reum inrenal dpoc cancer outcron 

predict DC3raw
egen DC3min=min(DC3raw)
egen DC3max=max(DC3raw)
gen IDC3=(DC3raw-DC3min)+1
sum IDC3

/* Indice de Bem-estar (condensa informações sobre qualidade do sono e 
capacidade motora) */

mca malsono cansaco difloc

predict BEraw
egen BEmin=min(BEraw)
egen BEmax=max(BEraw)
gen IBE=(BEraw-BEmin)+1
sum IBE

/* IBE2 com transtorno mental */

mca malsono cansaco difloc depress tmental

predict BE2raw
egen BE2min=min(BE2raw)
egen BE2max=max(BE2raw)
gen IBE2=(BE2raw-BE2min)+1
sum IBE2

/* Maior explicação da inercia pelo indice em IDC2 */
/* IDC2 incorpora transtornos mentais no bem-estar, então é uma informação
de bem-estar físico e mental/emocional */

/* Indice de Habitos Alimentares (alimantação não saudável) */

mca freqrefri freqdoce sal

predict HAraw
egen HAmin=min(HAraw)
egen HAmax=max(HAraw)
gen IHA=(HAraw-HAmin)+1
sum IHA

/* Quanto menor o IHA, piores habitos alimentares, ou seja, mais refrigerante,
mais doces, mais sal */


/* Indíce de Estilo de Vida (alcoolismo, tabagismo, sedentarismo) */

mca fumo2 freqalcool freqexerc

predict EVraw
egen EVmin=min(EVraw)
egen EVmax=max(EVraw)
gen IEV=(EVraw-EVmin)+1
sum IEV

/* Quanto maior o IEV mais saudável o estilo de vida, ou seja, não fumante, 
menos alcool, mas exercícios, porém exercícios excessivos (todos os dias são
prejudiciais, diminuem o IEV) */

/**** Estimar um logit ordenado e fazer o teste de Brant ****/


ologit autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc kg altura SU NE NO CO

ologit autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc kg altura SU NE NO CO, vce(robust)

brant, detail

svy: ologit autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc kg altura SU NE NO CO 

gologit2 autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc kg altura SU NE NO CO

gologit2 autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc kg altura SU NE NO CO, vce(robust)

svy: gologit2 autoav IDC3 IBE2 IHA IEV idade sexo branco ln_rendpc grauesc kg altura SU NE NO CO

/* Tabelas descritivas */

tab autoav
svy: tab autoav

tab autoav regiao
svy: tab autoav regiao

tab autoav sexo
svy: tab autoav sexo

tab autoav idoso
svy: tab autoav idoso

tab autoav branco
svy: tab autoav branco

tab autoav grauesc
svy: tab autoav grauesc

table autoav, contents(N rend_pc mean rend_pc sd rend_pc)

svy: table autoav, contents(N rend_pc mean rend_pc sd rend_pc)

table autoav, contents(N IDC3 mean IDC3 sd IDC3)

/* Uso de cinto de segurança */

gen cinto_bfr=o004

gen cinto_btr=o005

/* pressao arterial */

gen pressaofinal_s=w00407 /* sistolica */
gen pressaofinal_d=w00408 /* diastolica */

/* IMC e idade ao quadrado */

gen imcquad=imcfinal^2

gen idadequad=idade^2


save, replace
