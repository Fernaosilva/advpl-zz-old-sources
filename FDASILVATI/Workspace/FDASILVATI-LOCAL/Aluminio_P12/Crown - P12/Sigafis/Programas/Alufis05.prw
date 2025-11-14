#include "protheus.ch" 
#include "fileio.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFIS05  ³AUTOR: ³Katia Cilene Cruz      ³DATA: ³ 02/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gerar arquivo em formato txt para e-ISS de acordo com o    ³±±
±±³          ³ layout da prefeitura de Cabreuva.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Jose Francisco³24/03/11³ Chamado 212518 correcao do rotina de geracao ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Alufis05()   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _cCadastro := OemToAnsi("Geracao do Arquivo Eletronico ISS - Prefeitura de Cabreuva")
Local _nOpca     :=  0
Local _aSays     := {}
Local _aButtons  := {}
Local _aRegs     := {} 
Local _cPerg     := "ALUFIS05  "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(_aRegs,{_cPerg,"01",OemToAnsi("Data de ")	,OemToAnsi("Data de "),OemToAnsi("Data de "),"MV_CH1" ,"D",8,0,0,"G",""                    ,"mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"02",OemToAnsi("Data ate "),OemToAnsi("Data ate "),OemToAnsi("Data ate ")	,"MV_CH2" ,"D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"03",OemToAnsi("Nome do arquivo:"),OemToAnsi("Nome do arquivo:"),OemToAnsi("Nome do arquivo:"),"MV_CH3" ,"C",20,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(_aRegs,{_cPerg,"04",OemToAnsi("Nao Considerar Tes ?"),OemToAnsi("Nao Considerar Tes ?"),OemToAnsi("Nao Considerar Tes ?"),"MV_CH4" ,"C",20,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
ValidPerg(_aRegs,_cPerg)

Pergunte(_cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AADD(_aSays,OemToAnsi("Este programa tem como objetivo gerar um arquivo eletronico de ISS com base "))
AADD(_aSays,OemToAnsi("nas Notas de Entrada que possuem valor de ISS."))
AADD(_aSays,OemToAnsi("Layout de acordo com a prefeitura de Cabreuva."))

AADD(_aButtons, { 5,.T.,{|| Pergunte(_cPerg,.T. ) } } )
AADD(_aButtons, { 1,.T.,{|o| _nOpca:= 1, If( Confirma(), o:oWnd:End(), _nOpca:=0 ) }} )
AADD(_aButtons, { 2,.T.,{|o| o:oWnd:End() }} )
FormBatch( _cCadastro, _aSays, _aButtons )

If _nOpca == 1
	Processa({|lEnd| PrcEISS(),OemToAnsi("Processando.....")})		
Endif

Return(.T.)
               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Confirma  ³AUTOR: ³Katia Cilene Cruz      ³DATA: ³ 02/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Confirma geracao do arquivo eletronico e-ISS               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Confirma()

Return(MsgYesNo(OemToAnsi("Confirma geracao do arquivo eletronico e-ISS ?"),OemToAnsi("Arquivo Eletronico - e-ISS"))) 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³PrcEIss   ³AUTOR: ³Katia Cilene Cruz      ³DATA: ³ 02/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Gera arquivo e-ISS                                         ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PrcEiss()

Local _cDiret	:= GETMV('CE_DIRISS') // C:\TEMP\
Local _cFim 	:= CHR(13)+CHR(10)       // Caracter(es) para final de linha
Local _cArq 	:= IIF(Upper(Right(Alltrim(mv_par03),4))==".TXT",Alltrim(mv_par03),Alltrim(mv_par03)+".TXT")
Local _cLinha	

Private _nHdl

_nHdl	:=	fCreate(_cDiret+_cArq)
If _nHdl==-1
	MsgAlert("Nao foi possivel criar o arquivo!","Arquivo Eletronico e-ISS")
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona tabela NFE            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// Jose Francisco³24/03/11³ Chamado 212518 - foi criado uma query pra controlar varios itens na mesma nota gerando apenas 1 registro no TRBSD1

_cEol := CHR(13)+CHR(10)

_cQuery  := "SELECT D1_FILIAL,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_TES,Min(D1_A_TBISS) AS D1_A_TBISS,Sum(D1_TOTAL) AS D1_TOTAL,Sum(D1_VALISS) AS D1_VALISS,Sum(d1_baseiss) AS d1_baseiss,"+ _cEol
_cQuery  += "Min(D1_EMISSAO) AS D1_EMISSAO,Min(d1_tipo) d1_tipo,min(d1_ALIQISS) AS d1_ALIQISS FROM  " + RetSqlName("SD1") +" SD1 "     + _cEol
_cQuery  += " WHERE D1_FILIAL   = '" + xFilial("SD1")     + "'" + _cEol
_cQuery  += " AND   D1_EMISSAO >= '" + DtoS(MV_PAR01) + "'" + _cEol
_cQuery  += " AND   D1_EMISSAO <= '" + DtoS(MV_PAR02) + "'" + _cEol
_cQuery  += " AND   D1_A_TBISS <> ' ' " + _cEol
_cQuery  += " AND   D1_VALISS  <> 0 " + _cEol
_cQuery  += " AND   SD1.D_E_L_E_T_ = ' '"+ _cEol
_cQuery  += " GROUP BY D1_FILIAL,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA,D1_TES"+ _cEol
_cQuery  += " ORDER BY D1_FILIAL,D1_DOC,D1_SERIE,D1_FORNECE,D1_LOJA"+ _cEol
memowrite("ALUFIS05.SQL",_cQuery)
_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSD1", .F., .F. )

DbSelectArea("TRBSD1")
Dbgotop()
ProcRegua(RecCount())

                                                                                                                      
While !TRBSD1->(Eof()) 


    IncProc()

    If  TRBSD1->D1_TES $ MV_PAR04    
        DbSelectArea("TRBSD1")    	
    	DbSkip()
    	Loop
    EndIf

	DbSelectArea("SA2")		//Deve posicionar no cliente
	DbSetOrder(1)       
	DbSeek(xFilial("SA2")+TRBSD1->D1_FORNECE+TRBSD1->D1_LOJA)

	DbSelectArea("SF1")
	DbSetOrder(1)
	DbSeek(xFilial("SF1")+TRBSD1->d1_doc+TRBSD1->d1_serie+TRBSD1->d1_fornece+TRBSD1->d1_loja+TRBSD1->d1_tipo) 
	
	If ! Alltrim(sf1->f1_especie) $ GETMV('CE_ESPEISS') //NF;NFF;NFS;NF-ES;SPED;NFPS
	
	   DbSelectArea("TRBSD1")
	   DbSkip()
	   loop 
	   
	Endif   

	_cLinha := SM0->M0_CGC   
                                
	_cLinha += substr(TRBSD1->D1_EMISSAO,7,2) + '/' + substr(TRBSD1->D1_EMISSAO,5,2) + '/' + substr(TRBSD1->D1_EMISSAO,1,4)  
		
	_cLinha += substr(TRBSD1->D1_EMISSAO,7,2) + '/' + substr(TRBSD1->D1_EMISSAO,5,2) + '/' + substr(TRBSD1->D1_EMISSAO,1,4)
	
	_cLinha += TRBSD1->D1_DOC 

                       
	If SF1->F1_ESPECIE $ GETMV('CE_EARQEIS')   //NF;NFF
	
	   _cLinha += ' MISTA'
	   
	ElseIF ALLTRIM(SF1->F1_ESPECIE) $ GETMV('CE_TPNFS')  //NFS;
	   _cLinha += '   NFS' 
	                    
	Else     
	   _cLinha += '     R'
	   
	Endif	             


	_cLinha += "  "+IF(EMPTY(TRBSD1->D1_SERIE),"   ",left(TRBSD1->D1_SERIE,3))
	
	_cLinha += TRBSD1->D1_A_TBISS
	
    _clinha += transform((TRBSD1->D1_TOTAL*100),'9999999999999999')
                                                                      
    _clinha += transform((TRBSD1->d1_baseiss*100),'9999999999999999')
    
    _clinha += transform((TRBSD1->d1_valiss*100) ,'9999999999999999')
    
	_cLinha += SA2->A2_CGC  
	
	DbSelectArea("CC2")
	DbSeek(xFilial("CC2")+sa2->a2_est)

    _cEstSig := {'RO','AC','AM','RR','PA','AP','TO','MA','PI','CE','RN','PB','PE','AL','SE','BA','MG','ES','RJ','SP','PR','SC','RS','MS','MT','GO','DF'}
    _nP := aScan(_cEstSig,{|x| x==sa2->a2_est})
	_cEstCod := {'11','12','13','14','15','16','17','21','22','23','24','25','26','27','28','29','31','32','33','35','41','42','43','50','51','52','53'}

    _cLinha += _cEstCod[_nP]+SA2->A2_COD_MUN
	
	_cLinha += SA2->A2_EST
	
	_cLinha += 'N'

    _clinha += STRZERO((TRBSD1->d1_ALIQISS*100),4)

//--------------------	

	_cLinha += _cFim		//Fim de Registro

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravando registro   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If FWrite(_nHdl,_cLinha,Len(_cLinha)) != Len(_cLinha)
		MsgAlert("Ocorreu um erro na geracao do registro NFE : "+SF1->F1_DOC+' '+SF1->F1_SERIE,"Arquivo Eletronico - e-ISS")
		Return
	EndIf
	
	DbSelectArea("TRBSD1")
	DbSkip()

Enddo

fClose(_nHdl)

MsgInfo("Arquivo gerado com sucesso!","Arquivo Eletronico - e-ISS")

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³Validerg  ³AUTOR: ³Katia Cilene Cruz      ³DATA: ³ 02/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Validacao das perguntas (SX1)                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Livros Fiscais - Aluminio Coorporativo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ValidPerg(_aRegs,_cPerg)

_cAlias := Alias()
DbSelectArea("SX1")
DbSetOrder(1)

For _i:=1 to Len(_aRegs)
	If !DbSeek(_cPerg+_aRegs[_i,2])
		RecLock("SX1",.T.)
		For _j:=1 to FCount()
         If _j <= Len(_aRegs[_i])		
				FieldPut(_j,_aRegs[_i,_j])
			EndIf	
		Next
		MsUnlock()
		dbCommit()
	Endif
Next
DbSelectArea(_cAlias)
                            
Return
