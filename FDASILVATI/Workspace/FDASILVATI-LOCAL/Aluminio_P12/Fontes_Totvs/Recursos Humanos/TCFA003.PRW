#INCLUDE "PROTHEUS.CH"
#INCLUDE "TCFA003.CH"
/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³ TCFA003  ³ Autor ³ Marinaldo de Jesus    ³ Data ³20/12/2001³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Geracao de senhas para o Terminal de Consultas				³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³ TCFA003()                                                  ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Emerson G.R.³29/07/05³083413³Nao estava apagando senha de usuarios.  	³
³Andreia     ³28/09/06³105515³Faltava a descricao do combo, da pergunta ³
³            ³        ³      ³11, em espanhol e ingles.                	³
³Kelly       ³23/04/08³144030³Ajuste no grupo de perguntas - Aumento de ³
³            ³        ³      ³10 para 12 para informar categorias.      ³
³Allyson M.  ³10/11/09³27121/³Criado PE TCFA03FIL p/ filtrar funcionario³
³            ³        ³  2009³na geracao de senhas.      				³
³Alex Fagunde³16/05/11³06757/³Alterada as informacoes consideradas na   ³
³            ³        ³  2011³montagem da senha para acesso TCF -Bolivia³
³Luis Ricardo³08/09/11³022487³Ajuste no tamanho das perguntas Filial De ³
³Cinalli     ³        ³  2011³e Ate do Grupo de Perguntas TCFPAS.		³
³R.Berti     ³06/12/11³TEBG82³PERU e outros: Novo MV_TCFSDOC.  Se = '2' ³
³            ³        ³      ³usara' RA_RG ao inves de RA_CIC /Ger.Senha³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function TCFA003()

Local aArea		:= GetArea()
Local aAreaSRA	:= {}
Local aSays		:= {}
Local aButtons	:= {}
Local cTCFSDoc	:= SuperGetMv( "MV_TCFSDOC" , .F. , "1" ) // '1' = Utiliza CPF   '2'= Utiliza RG
Local cDescSDoc:= AllTrim( RetTitle( If( cTCFSDoc=="2", "RA_RG", "RA_CIC" ) ) )
Local nOpca	:= 0.00
Local oDlg

Private cCadastro := OemtoAnsi( STR0001 ) //"Gera‡„ção de Senhas para os funcionários"

AjustaSX1() // Atualiza Help perguntas

IF ( ChkVazio("SRA") )
	
	aAreaSRA := SRA->( GetArea() )
	
	aAdd(aSays,OemToAnsi( STR0002 ) ) //"Este programa gera as senhas dos funcionários para consulta no Terminal - (RH OnLine)."
	aAdd(aSays,OemToAnsi( STR0003 ) ) //"A senha é formada da seguinte forma: "

	If cPaisLoc == "BRA"
		aAdd(aSays,OemToAnsi( STR0004 ) ) //"Ano de Nascimento do Funcionário + Dia Admissäo + Dígito do CPF."
		aAdd(aSays,OemToAnsi( STR0006 ) ) //"Ex.: Um funcionário nascido em 20/11/66, admitido em 14/09/90 e"
		aAdd(aSays,OemToAnsi( STR0005 ) ) //"com CPF 123732768-55, a senha gerada será: ** 661455 ** "
	Else
		aAdd(aSays,OemToAnsi( STR0007 + cDescSDoc + '.') ) //"Ano de Nascimento do Funcionário + Dia Admissäo + 2 últimos dígitos do campo "
		aAdd(aSays,OemToAnsi( STR0006 ) ) //"Ex.: Um funcionário nascido em 20/11/66, admitido em 14/09/90 e"
		aAdd(aSays,OemToAnsi( STR0008 + cDescSDoc + STR0009 ) ) //"com "XXXX" 123732768-55, a senha gerada será: ** 661455 ** "
	EndIf

	aAdd(aButtons, { 5,.T.,{|| Pergunte("TCFPAS",.T. ) } } )
	aAdd(aButtons, { 1,.T.,{|o| nOpca := 1,IF( gpconfOK() , FechaBatch() , nOpca := 0 ) } } )
	aAdd(aButtons, { 2,.T.,{|o| FechaBatch() }} )
	
	FormBatch( cCadastro, aSays, aButtons,,, If(cPaisLoc<>"BRA",580,) )

	IF ( nOpcA == 1 )
		Processa( { || TCFA003Gera() } )
	EndIF

	RestArea( aAreaSRA )
	
EndIF

RestArea( aArea )

Return( NIL )

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³TCFA003Gera³ Autor ³ Marinaldo de Jesus    ³ Data ³20/12/2001³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³ Geracao de senhas                                        	 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ TCFA003                                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Static Function TCFA003Gera()

Local bEval		:= { |e| &(e) }
Local cExclui	:= "" 
Local cFim		:= ""
Local cSenha	:= ""
Local lRet		:= .T.
Local lTCFA03FIL:= ExistBlock("TCFA03FIL")
Local cDocOfic	:= ""
Local cTCFSDoc	:= SuperGetMv( "MV_TCFSDOC" , .F. , "1" ) // '1' = Utiliza CPF   '2'= Utiliza RG

Private cInicio := ""

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Carrega Pergunte														³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Pergunte("TCFPAS",.F.)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Carregando mv_par para variaveis do Sistema.                           ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Private cFilDe		:= mv_par01				//Filial De
Private cFilAte		:= mv_par02				//Filial Ate
Private cMatDe		:= mv_par03				//Matricula De
Private cMatAte		:= mv_par04				//Matricula Ate
Private cNomeDe		:= mv_par05				//Nome De
Private cNomeAte	:= mv_par06				//Nome Ate
Private dAdmissDe	:= mv_par07				//Admissao De
Private dAdmissAte	:= mv_par08				//Admissao Ate
Private cSituacao	:= mv_par09				//Situacaoes
Private cCategoria	:= mv_par10				//Categorias
Private lClearPassW := ( mv_par11 == 2 )	//Gerar ou Limpar

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Bloco que definira a Consistencia da Parametrizacao dos Intervalos sele³
³cionados nas Perguntas De? Ate?.                                       ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
cExclui := cExclui + "(RA_FILIAL  < cFilDe     .or. RA_FILIAL  > cFilAte    ).or."
cExclui := cExclui + "(RA_MAT     < cMatDe     .or. RA_MAT     > cMatAte    ).or." 
cExclui := cExclui + "(RA_NOME    < cNomeDe    .or. RA_NOME    > cNomeAte   ).or." 
cExclui := cExclui + "(RA_ADMISSA  < dAdmissDe .or. RA_ADMISSA > dAdmissAte ).or." 
cExclui := cExclui + "!(RA_SITFOLH$cSituacao)  .or. !(RA_CATFUNC$cCategoria)"

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carrega a Regua de Processamento									   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
ProcRegua( SRA->(RecCount() ) )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Posiciona no Primeiro Registro Selecionado nos Parametros De/Ate     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
dbSelectArea("SRA")
SRA->( dbSetOrder(01) )
SRA->( dbSeek( cFilDe + cMatDe , .T. ) )
cInicio	:= "RA_FILIAL + RA_MAT"
cFim	:= cFilAte + cMatAte

While SRA->( !Eof() .and. Eval( bEval , cInicio ) <= cFim )

    /*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Aborta o Processamento                            ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IncProc()

	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³Consiste Intervalo das Perguntas De? Ate?                              ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	IF SRA->( Eval( bEval , cExclui ) )
		SRA->( dbSkip() )
		Loop
	EndIF
	
	//PE para filtrar funcionarios na geracao de senhas
    If lTCFA03FIL
		lRet := ExecBlock("TCFA03FIL", .F., .F.)
		If( ValType(lRet) <> "L", lRet := .T., )	    
    EndIf
    
    If lRet

		If cTCFSDoc == "2"
			cDocOfic := SRA->RA_RG
		Else
			cDocOfic := SRA->RA_CIC
		EndIf
		/*
		ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		³Grava a Senha Padrao ou Limpa o Conteudo do campo RA_SENHA             ³
		ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
		IF !lClearPassW .And. Empty(SRA->RA_SENHA)
			cSenha	:= SRA->( Substr( Dtos( RA_NASC ) , 3 , 2 ) + Substr( Dtos( RA_ADMISSA ) , -2 ) + Substr( AllTrim( cDocOfic ) , -2 ) )
			Reclock("SRA",.F.)
			SRA->RA_SENHA := Embaralha(cSenha,0) 
			SRA->( Msunlock() )
		ElseIF ( lClearPassW )
			Reclock("SRA",.F.)
			SRA->RA_SENHA := Space( Len( SRA->RA_SENHA ) )
			SRA->( Msunlock() )
		EndIF
			
	EndIf	

	SRA->( dbSkip() )

End While

Return( NIL )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Ricardo Berti       º Data ³  06/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza help das perguntas                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TCFA003.PRW                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaSx1()

Local aArea	:= GetArea()
Local aAreaSX1	:= SX1->( GetArea() )
Local aRegs     := {}
Local aHelpPor	:= {}
Local aHelpEng	:= {}
Local aHelpSpa	:= {}
Local cPerg	:= PadR("TCFPAS",Len(SX1->X1_GRUPO))
Local lUpdate	:= .T.

DbSelectArea("SX1")
dbSetOrder(1)

If !dbSeek(cPerg+"01")

/* Begin - Grupo TCFPAS incluido na 11.5 - Excluir para a Proxima Versao */
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³           Grupo  Ordem   Pergunta Portugues     Pergunta Espanhol       Pergunta Ingles 		Variavel  Tipo Tamanho Decimal Presel  GSC Valid                              Var01      Def01              DefSPA1   DefEng1 Cnt01             Var02   Def02    		  DefSpa2  		 DefEng2		  Cnt02 Var03 Def03      DefSpa3    DefEng3  Cnt03  Var04  Def04     DefSpa4    DefEng4  Cnt04  Var05  Def05       DefSpa5	 DefEng5   Cnt05  XF3  GrgSxg	cPyme	aHelpPor	aHelpEng	aHelpSpa    cHelp        ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	aAdd(aRegs,{"TCFPAS",'01' ,'Filial De         ?','¿De Sucursal        ?','From Branch        ?','mv_ch1','C'  ,FWGETTAMFILIAL	,0      ,0     ,'G','                                ','mv_par01','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	       ,''   	  		,''	 ,''   ,'       ' ,''   	 ,''   	  ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'SM0',''		,''		,{}			,{}			,{}			,'.RHFILDE.'})
	aAdd(aRegs,{"TCFPAS",'02' ,'Filial Ate        ?','¿A  Sucursal        ?','To   Branch        ?','mv_ch2','C'  ,FWGETTAMFILIAL	,0      ,0     ,'G','naovazio                        ','mv_par02','               '  ,''		 ,''	 ,REPLICATE('9',02) ,''   ,'        	   ',''   	       ,''  	        ,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,'' 	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'SM0',''		,''		,{}			,{}			,{}			,'.RHFILAT.'})
	aAdd(aRegs,{"TCFPAS",'03' ,'Matricula De       ?','¿De Matricula       ?','From Registration  ?','mv_ch3','C'  ,06     ,0      ,0     ,'G','                                ','mv_par03','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''    	       ,''  	  		,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,'' 	   ,''		 ,''	,'SRA',''		,''		,{}			,{}			,{}			,'.RHMATD.'})
	aAdd(aRegs,{"TCFPAS",'04' ,'Matricula Ate      ?','¿A  Matricula       ?','To   Registration  ?','mv_ch4','C'  ,06     ,0      ,0     ,'G','naovazio                        ','mv_par04','               '  ,''		 ,''	 ,REPLICATE('Z',06) ,''   ,'        	   ',''    	       ,''  	  		,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ','' 		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'SRA',''		,''		,{}			,{}			,{}			,'.RHMATA.'})
	aAdd(aRegs,{"TCFPAS",'05' ,'Nome De            ?','¿De Nombre          ?','From Name          ?','mv_ch5','C'  ,30     ,0      ,0     ,'G','                                ','mv_par05','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''    	       ,''  	  		,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,'' 	   ,''		 ,''	,'   ',''		,''		,{}			,{}			,{}			,'.RHNOMED.'})
	aAdd(aRegs,{"TCFPAS",'06' ,'Nome Ate           ?','¿A  Nombre          ?','To   Name          ?','mv_ch6','C'  ,30     ,0      ,0     ,'G','naovazio                        ','mv_par06','               '  ,''		 ,''	 ,REPLICATE('Z',30) ,''   ,'        	   ',''    	       ,''  	  		,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,'' 	   ,''		 ,''	,'   ',''		,''		,{}			,{}			,{}			,'.RHNOMEA.'})
	aAdd(aRegs,{"TCFPAS",'07' ,'Admissao De        ?','¿De Admission       ?','From Admission     ?','mv_ch7','D'  ,08     ,0      ,0     ,'G','                                ','mv_par07','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 	   ,''   	  	 	,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''		,''		,{}			,{}			,{}			,'.TCFPAS07.'})
	aAdd(aRegs,{"TCFPAS",'08' ,'Admissao Ate       ?','¿A  Admission       ?','To   Admission     ?','mv_ch8','D'  ,08     ,0      ,0     ,'G','naovazio                        ','mv_par08','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 	   ,''  	  		,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''		,''		,{}			,{}			,{}			,'.TCFPAS08.'})
	aAdd(aRegs,{"TCFPAS",'09' ,'Situacoes          ?','¿Situaciones a Impr ?','Status             ?','mv_ch9','C'  ,05     ,0      ,0     ,'G','fSituacao                       ','mv_par09','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 	   ,''  	  		,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''		,''		,{}			,{}			,{}			,'.RHSITUA.'})
	aAdd(aRegs,{"TCFPAS",'10' ,'Categorias         ?','¿Categorias  a Impr ?','Categories         ?','mv_cha','C'  ,12     ,0      ,0     ,'G','fCategoria                      ','mv_par10','               '  ,''		 ,''	 ,'                ',''   ,'        	   ',''   	 	   ,''  	  		,''	 ,''   ,'       ' ,''   	 ,''      ,''	 ,''	,'       ',''  		 ,''  	  ,''	 ,''	,''			,''  	   ,''		 ,''	,'   ',''		,''		,{}			,{}			,{}			,'.RHCATEG.'})
	aAdd(aRegs,{"TCFPAS",'11' ,'Processamento      ?','¿Procesamiento      ?','Processing         ?','mv_chb','N'  ,01     ,0      ,1     ,'C','                                ','mv_par11','Gerar Senha    '  ,'Generar Se¤a','Create Password','   ',''   ,'Apagar Senha   ','Borrar Se¤a','Clear PassWord','' ,''   ,'       ' ,''        ,''      ,''   ,''    ,'       ',''        ,''      ,''    ,''	,''         ,''	       ,''       ,''    ,'   ',''		,''		,{}			,{}			,{}			,'.TCFPAS11.'})
	/*
	ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	³ Carrega as Perguntas no SX1                                  ³
	ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	ValidPerg(aRegs,"TCFPAS")
/* End Excluir para a Proxima Versao */
EndIf

aHelpPor := {'Informe a data de admissão inicial dos ','funcionários para o filtro dos dados.'}
aHelpSpa := {'Informe la fecha de ingreso inicial de ','los empleados para filtrar los datos.'}
aHelpEng := {'Enter the initial date of admission of ','employees for the data filter.'}
PutSX1Help("P.TCFPAS07.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

aHelpPor := {'Informe a data de admissão final dos ','funcionários para o filtro dos dados.'}
aHelpSpa := {'Informe la fecha de ingreso final de ','los empleados para filtrar los datos.'}
aHelpEng := {'Enter final date of admission of ','employees for the data filter.'}
PutSX1Help("P.TCFPAS08.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

aHelpPor := {'Selecione o tipo do processamento: ','Gerar ou Apagar Senhas.'}
aHelpSpa := {'Seleccione el tipo de procesamiento: ','generar o borrar contrasenas.'}
aHelpEng := {'Select the type of processing: ','Generate or Erase Passwords.'}
PutSX1Help("P.TCFPAS11.",aHelpPor,aHelpEng,aHelpSpa,lUpDate)

DbSelectArea("SX1")
dbSetOrder(1)

If dbSeek(cPerg+"07") .And. Empty(X1_HELP) 
	RecLock('SX1',.F.)
	X1_HELP := '.TCFPAS07.'
	MSUnlock()
EndIf
If dbSeek(cPerg+"08") .And. Empty(X1_HELP) 
	RecLock('SX1',.F.)
	X1_HELP := '.TCFPAS08.'
	MSUnlock()
EndIf
If dbSeek(cPerg+"11") .And. Empty(X1_HELP) 
	RecLock('SX1',.F.)
	X1_HELP := '.TCFPAS11.'
	MSUnlock()
EndIf

RestArea(aAreaSX1)     
RestArea(aArea)     

Return Nil
