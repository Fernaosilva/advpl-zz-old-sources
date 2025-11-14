#Include 'Protheus.ch'

Function SmSE6Template()
Local aTemplate
If SmCanTemplate("SE6")
	aTemplate := template()
	If !Empty(aTemplate)
		SmArrTemplate("SE6", aTemplate)
	Endif
EndIf

Return

Static Function template()
Local cRamo    := SmRamoAtiv()
Local cDescTp1 := "Informe o deslocamento em dias a partir da Data Base. Ex.:00,30 - 1a. parc. à vista - 2a. parc. 30 dias."
Local cDescTp3 := "Parcelas fixas com intervalos e dias de pagamentos padronizados. Ex.: 3,42,7,14,21,28"
Local aRet     := {}

If cRamo == "003" //Saúde
	aAdd(aRet,{'E6_CODCND','E6_TIPO','E6_DESCTP','E6_COND','E6_DESCRI','E6_DDD','E6_QTDPARC'})
	aAdd(aRet,{"001","1",cDescTp1,"00","A VISTA","1",1})
	aAdd(aRet,{"002","1",cDescTp1,"30","30 DIAS","1",1})
	aAdd(aRet,{"003","1",cDescTp1,"30,60","30/60 DIAS","1",2})
	aAdd(aRet,{"004","1",cDescTp1,"30,60,90","30/60/90 DIAS","1",3})
	aAdd(aRet,{"005","1",cDescTp1,"30,60,90,120","30/60/90/120 DIAS","1",4})
	aAdd(aRet,{"006","1",cDescTp1,"20,40","20/40 DIAS","1",2})
	aAdd(aRet,{"007","1",cDescTp1,"20,40,60","20/40/60 DIAS","1",3})
	aAdd(aRet,{"008","1",cDescTp1,"7","7 DIAS","1",1})
	aAdd(aRet,{"009","1",cDescTp1,"10","10 DIAS","1",1})
	aAdd(aRet,{"010","1",cDescTp1,"15","15 DIAS","1",1})
	aAdd(aRet,{"011","1",cDescTp1,"45","45 DIAS","1",1})
	aAdd(aRet,{"012","3",cDescTp3,"2,0,0","ENTRADA + 1 VEZ","1",2})
	aAdd(aRet,{"013","3",cDescTp3,"3,0,0","ENTRADA + 2 VEZES","1",3})
	aAdd(aRet,{"014","3",cDescTp3,"4,0,0","ENTRADA + 3 VEZES","1",4})
	aAdd(aRet,{"015","3",cDescTp3,"5,0,0","ENTRADA + 4 VEZES","1",5})
	aAdd(aRet,{"016","3",cDescTp3,"6,0,0","ENTRADA + 5 VEZES","1",6})
	aAdd(aRet,{"017","3",cDescTp3,"7,0,0","ENTRADA + 6 VEZES","1",7})
	aAdd(aRet,{"018","3",cDescTp3,"8,0,0","ENTRADA + 7 VEZES","1",8})
	aAdd(aRet,{"019","3",cDescTp3,"9,0,0","ENTRADA + 8 VEZES","1",9})
	aAdd(aRet,{"020","3",cDescTp3,"10,0,0","ENTRADA + 9 VEZES","1",10})
Else
	aAdd(aRet,{'E6_CODCND','E6_TIPO','E6_DESCTP','E6_DESCRI','E6_DDD','E6_CHEQ','E6_SOLID','E6_IPI','E6_VLRMIN','E6_UMOVME','E6_MSEXP','E6_UMOVINT','E6_UMOVID','E6_UMOVATV','E6_IPDVCHV','E6_QTDPARC','E6_COND'})
	aAdd(aRet,{"001","1","","A VISTA","1","","","",0,"","","","","","",1,"00"})
	aAdd(aRet,{"002","1","","15 DIAS","1","","","",0,"","","","","","",1,"15"})
	aAdd(aRet,{"003","1","","21 DIAS","1","","","",0,"","","","","","",1,"21"})
	aAdd(aRet,{"004","1","","28 DIAS","1","","","",0,"","","","","","",1,"28"})
	aAdd(aRet,{"005","1","","30 DIAS","1","","","",0,"","","","","","",1,"30"})
	aAdd(aRet,{"006","1","","2 VEZES C/ ENTRADA","1","","","",0,"","","","","","",2,"00,30"})
	aAdd(aRet,{"007","1","","2 VEZES - 15 E 45","1","","","",0,"","","","","","",2,"15,45"})
	aAdd(aRet,{"008","1","","2 VEZES - 30 E 60","1","","","",0,"","","","","","",2,"30,60"})
	aAdd(aRet,{"009","1","","3 VEZES 00, 30 E 60","1","","2","2",0,"","","","","","",3,"00,30,60"})
	aAdd(aRet,{"010","1","","3 VEZES S/ ENTRADA","1","","","",0,"","","","","","",3,"30,60,90"})
	aAdd(aRet,{"011","1","","4 VEZES 00/30/60/90","1","","","",0,"","","","","","",4,"00,30,60,90"})
	aAdd(aRet,{"012","1","","4 VEZES S/ ENTRADA","1","","","",0,"","","","","","",4,"30,60,90,120"})
	aAdd(aRet,{"013","1","","5 VEZES C/ ENTRADA","1","","","",0,"","","","","","",5,"00,30,60,90,120"})
	aAdd(aRet,{"014","1","","5 VEZES S/ ENTRADA","1","","","",0,"","","","","","",5,"30,60,90,120,150"})
	aAdd(aRet,{"015","1","","A VISTA FORA DIA","2","","","",0,"","","","","","",1,"00"})
	aAdd(aRet,{"016","1","","2 VEZES FORA DIA","2","","","",0,"","","","","","",2,"00,30"})
	aAdd(aRet,{"017","1","","3 VEZES FORA DIA","2","","","",0,"","","","","","",3,"00,30,60"})
	aAdd(aRet,{"018","1","","4 VEZES FORA DIA","2","","","",0,"","","","","","",4,"00,30,60,90"})
	aAdd(aRet,{"019","1","","A VISTA FORA MES","5","","","",0,"","","","","","",1,"00"})
	aAdd(aRet,{"020","1","","2 VEZES FORA MES","5","","","",0,"","","","","","",2,"00,30"})
	aAdd(aRet,{"021","1","","3 VEZES FORA MES","5","","","",0,"","","","","","",3,"00,30,60"})
	aAdd(aRet,{"022","1","","4 VEZES FORA MES","5","","","",0,"","","","","","",4,"00,30,60,90"})
	aAdd(aRet,{"030","3","","A VISTA-30D/15,25","1","","","",0,"","","","","","",1,"1,30,15,25"})
	aAdd(aRet,{"031","3","","2 VEZES-30D/01,15","1","","","",0,"","","","","","",2,"2,30,01,15"})
	aAdd(aRet,{"032","3","","3 VEZES-30D/01,15,25","1","","","",0,"","","","","","",3,"3,30,01,15,25"})
	aAdd(aRet,{"050","7","","1 VEZ - DIA 01","2","","","",0,"","","","","","",1,"01,01,01,01,01,01,01,01,01,01,01,01,01"})
	aAdd(aRet,{"051","7","","5 VEZES - DIA 05","2","","","",0,"","","","","","",5,"05,05,05,05,05,05,05,05,05,05,05,05,05"})
	aAdd(aRet,{"052","7","","10 VEZES - DIA 10","2","","","",0,"","","","","","",10,"10,10,10,10,10,10,10,10,10,10,10,10,10"})
	aAdd(aRet,{"053","7","","12 VEZES - DIA 12","2","","","",0,"","","","","","",12,"12,12,12,12,12,12,12,12,12,12,12,12,12"})
	aAdd(aRet,{"054","7","","24 VEZES - DIA 24","2","","","",0,"","","","","","",24,"24,24,24,24,24,24,24,24,24,24,24,24,42"})
EndIf

Return aRet