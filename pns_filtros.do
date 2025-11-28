/* Filtros da base */

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_decil.dta"

/* Excluir DF */

drop if DF==1

save "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_filtros.dta"

use "C:\Users\auber\Desktop\PPGDE\Artigos\Artigo PNS\Dados_PNS\pespns2013_filtros.dta"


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
drop if imcfinal==.
drop if c009==9


/* MCA pós filtros */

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

mca fumo2 freqalcool2 

predict EV3raw
egen EV3min=min(EV3raw)
egen EV3max=max(EV3raw)
gen IEV3=(EV3raw-EV3min)+1
sum IEV3

gen IEV3p=(EV3raw-EV3min)/(EV3max-EV3min)

mca fumo2 c_alcool

predict EV4raw
egen EV4min=min(EV4raw)
egen EV4max=max(EV4raw)
gen IEV4=(EV4raw-EV4min)+1
sum IEV4

gen IEV4p=(EV4raw-EV4min)/(EV4max-EV4min)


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

/* Bem-estar fisico e mental */

mca malsono cansaco difloc depress tmental

predict BEraw
egen BEmin=min(BEraw)
egen BEmax=max(BEraw)
gen IBE=(BEraw-BEmin)+1
sum IBE

gen IBEp=(BEraw-BEmin)/(BEmax-BEmin)

/* Modelos */

/* logit */

logit saudavel IDCp IBEp IHAp IEVp idade idadequad sexo branco plano imcfinal imcquad cinturafinal pressaofinal_s pressaofinal_d ln_rendpc grauesc SU NE NO CO, vce(robust)

/* ologit */

ologit autoav IDCp IBEp IHAp IEVp idade sexo branco plano imcfinal cinturafinal ln_rendpc grauesc SU NE NO CO, vce(robust)

brant

gologit2 autoav IDCp IBEp IHAp IEVp idade sexo branco plano imcfinal cinturafinal ln_rendpc grauesc SU NE NO CO, vce(robust)


 
save, replace
