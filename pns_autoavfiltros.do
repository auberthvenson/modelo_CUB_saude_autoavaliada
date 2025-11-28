/* Base autoav filtrada */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pns2013_autoav.dta"

drop if DF==1

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_autoavfiltros.dta"

clear all

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_autoavfiltros.dta"

svyset UPA_PNS [pweight=v0029], strata(v0024) vce(linearized) singleunit(certainty)

/* Exlcuir gestantes */

drop if p005==1

/* Excluir indigenas */

drop if c009==5

/*Excluir quem estuda e trabalha */

drop if d002==1 & e001==1

/* Excluir funcionario publico */

drop if e014==4

/* Excluir dados faltantes */

drop if grauesc==.
drop if diab==.
drop if hipten==. 
drop if coles==. 
drop if card==. 
drop if avc==. 
drop if asma==. 
drop if reum==. 
drop if inrenal==. 
drop if dpoc==. 
drop if cancer==. 
drop if outcron==.
drop if malsono==. 
drop if cansaco==. 
drop if difloc==. 
drop if depress==. 
drop if tmental==.
drop if imc==.
drop if c009==9

/* Quintos de renda */


centile rend_pc, centile(10(10)90)

centile rend_pc, centile(25(25)75)

centile rend_pc, centile(20(20)80)

gen quintrendpc = 1 if rend_pc<=50
replace quintrendpc = 2 if rend_pc>50 & rend_pc<= 226
replace quintrendpc = 3 if rend_pc>226 & rend_pc<=400
replace quintrendpc = 4 if rend_pc>400 & rend_pc<=800
replace quintrendpc = 5 if rend_pc>800

svy: tab quintrendpc autoav

/* deficiencias */

gen def_int=1 if g001==1
replace def_int=0 if g001==2

gen def_fis=1 if g006==1
replace def_fis=0 if g006==2

gen def_aud=1 if g014==1
replace def_aud=0 if g014==2

gen def_vis=1 if g021==1
replace def_vis=0 if g021==2


/* exercicios */

g exercicio=1 if p034==1
replace exercicio=0 if p034==2

 replace freqexerc=0 if freqexerc==.

/* Índices de Saúde */

/* Doencas Cronicas */

mca diab hipten coles card avc asma reum inrenal dpoc cancer outcron 

predict DCraw
egen DCmin=min(DCraw)
egen DCmax=max(DCraw)
gen IDC=(DCraw-DCmin)+1
sum IDC

gen IDCp=(DCraw-DCmin)/(DCmax-DCmin)

/* Habitos Alimentares */

mca freqrefri freqdoce sal

predict HAraw
egen HAmin=min(HAraw)
egen HAmax=max(HAraw)
gen IHA=(HAraw-HAmin)+1
sum IHA

gen IHAp=(HAraw-HAmin)/(HAmax-HAmin)

mca freqrefri freqdoce freqsalad sal

predict HA2raw
egen HA2min=min(HA2raw)
egen HA2max=max(HA2raw)
gen IHA2=(HA2raw-HA2min)+1
sum IHA2

gen IHA2p=(HA2raw-HA2min)/(HA2max-HA2min)

/* Bem-estar fisico e mental */

mca malsono cansaco difloc depress tmental

predict BEraw
egen BEmin=min(BEraw)
egen BEmax=max(BEraw)
gen IBE=(BEraw-BEmin)+1
sum IBE

gen IBEp=(BEraw-BEmin)/(BEmax-BEmin)

mca malsono cansaco difloc depress tmental def_int def_fis def_aud def_vis

predict BE2raw
egen BE2min=min(BE2raw)
egen BE2max=max(BE2raw)
gen IBE2=(BE2raw-BE2min)+1
sum IBE2

gen IBE2p=(BE2raw-BE2min)/(BE2max-BE2min)

/* Estilo de Vida */

mca fumo2 freqalcool2 freqexerc2

predict EVraw
egen EVmin=min(EVraw)
egen EVmax=max(EVraw)
gen IEV=(EVraw-EVmin)+1
sum IEV

gen IEVp=(EVraw-EVmin)/(EVmax-EVmin)

mca fumo2 c_alcool p_exerc

predict EV2raw
egen EV2min=min(EV2raw)
egen EV2max=max(EV2raw)
gen IEV2=(EV2raw-EV2min)+1
sum IEV2

gen IEV2p=(EV2raw-EV2min)/(EV2max-EV2min)


mca fumo2 freqalcool2 freqexerc2 tv

predict EV3raw
egen EV3min=min(EV3raw)
egen EV3max=max(EV3raw)
gen IEV3=(EV3raw-EV3min)+1
sum IEV3

gen IEV3p=(EV3raw-EV3min)/(EV3max-EV3min)

mca fumo2 c_alcool p_exerc tv

predict EV4raw
egen EV4min=min(EV4raw)
egen EV4max=max(EV4raw)
gen IEV4=(EV4raw-EV4min)+1
sum IEV4

gen IEV4p=(EV4raw-EV4min)/(EV4max-EV4min)

mca fumo2 freqalcool2 p_exerc tv

predict EV5raw
egen EV5min=min(EV5raw)
egen EV5max=max(EV5raw)
gen IEV5=(EV5raw-EV5min)+1
sum IEV5

gen IEV5p=(EV5raw-EV5min)/(EV5max-EV5min)

mca fumo2 freqalcool2 tv /* melhor IEV */

predict EV6raw
egen EV6min=min(EV6raw)
egen EV6max=max(EV6raw)
gen IEV6=(EV6raw-EV6min)+1
sum IEV6

gen IEV6p=(EV6raw-EV6min)/(EV6max-EV6min) 

mca fumo2 freqalcool2 p_exerc tv2

predict EV7raw
egen EV7min=min(EV7raw)
egen EV7max=max(EV7raw)
gen IEV7=(EV7raw-EV7min)+1
sum IEV7

gen IEV7p=(EV7raw-EV7min)/(EV7max-EV7min)

/* Modelos binários */

logit saudavel IDCp IBEp IHAp IEV6p urb idade sexo branco plano imc cintura pressao_s pressao_d ln_rendpc grauesc SU NE NO CO, vce(robust)

/* Modelos ordenados */

ologit autoav IDCp IBEp IHAp IEV6p urb idade sexo branco plano imc cintura pressao_s pressao_d ln_rendpc grauesc SU NE NO CO, vce(robust)

oprobit autoav IDCp IBEp IHAp IEV6p urb idade sexo branco plano imc cintura pressao_d ln_rendpc grauesc SU NE NO CO, vce(robust)


brant

gologit2 autoav IDCp IBEp IHAp IEV7p urb idade sexo branco plano imc cintura pressao_s pressao_d ln_rendpc grauesc SU NE NO CO, vce(robust)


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

svy: tab autoav branco if sexo==0
svy: tab autoav branco if sexo==1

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

tab autoav catimc2
svy: tab autoav catimc2

tab comorb saudavel
svy: tab comorb saudavel

tab comorb2 saudavel
svy: tab comorb2 saudavel

tab catimc2 saudavel
svy: tab catimc2 saudavel

tab catimc2 saudavel
svy: tab catimc2 saudavel

 svy: tab autoav branco if sexo==0
 
  svy: tab autoav branco if sexo==1
  
 /* Graficos Indices */
 
histogram IDCp, percent

histogram IBEp, percent

histogram IHAp, percent

histogram IEV6p, percent

twoway (mband IDCp autoav)

twoway (mband IHAp autoav)

twoway (mband IEV6p autoav)

twoway (mband IBEp autoav)

twoway (mband IDCp etaria)

twoway (mband IHAp etaria)

twoway (mband IEV6p etaria)

twoway (mband IBEp etaria)

twoway (mband IDCp rend_pc)

twoway (mband IHAp rend_pc)

twoway (mband IEV6p rend_pc)

twoway (mband IBEp rend_pc)

/* descritivas */

svy: mean IDCp IBEp IHAp IEV6p

svy: mean IDCp IBEp IHAp IEV6p if sexo==0

svy: mean IDCp IBEp IHAp IEV6p if sexo==1

svy: mean rend_pc

svy: mean rend_pc if sexo==0

svy: mean rend_pc if sexo==1

svy: tab grauesc

svy: tab grauesc if sexo==0

svy: tab grauesc if sexo==1

svy: tab etaria

svy: tab etaria if sexo==0

svy: tab etaria if sexo==1


 
save, replace 
