/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa = MTA650I  													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 05/11/14   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Ponto de entrada executado apos a gracao da OP (SC2)        ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Nitere - PCP                                                      ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function MTA650I
// Declaracao de variaveis locais
Local cProduto		:= sc2->C2_PRODUTO 		// Produto
Local nQuant        := sc2->C2_QUANT 		// Quantidade     
Local nNumSerUlt	:= ''	 				// Ultimo numero de serie
Local nNumSerIni    := 0	 				// Numero de serie inicial
Local nNumSerFim    := 0	 				// Numero de serie final
Local cNumOp		:= sc2->C2_NUM 			// Numero da OP
Local cItemOp		:= sc2->C2_ITEM			// Item da OP
Local cSequOp		:= sc2->C2_SEQUEN		// Sequencia da OP
Local aDados		:= {}					// Dados de gravacao
Local nNumSer		:= ""					// Numero de serie
Local dEmiOP		:= sc2->C2_EMISSAO		// Emissao da OP
local cAno			:= ''					// ano para o serial
local cSemana		:= ''					// numero de semana do ano para o serial
local xNumSerUlt	:= ''					// sequencia auxiliar de geração de numero de serie
local lSerIBM		:= .f.					// gera serial IBM
local cPartNum		:= ''					// Part Number IBM
local cCodEmIBM		:= getmv('MV_#CODIBM')	// Codigo da empresa na IBM
local cNumSerIBM	:= ''					// numero de serie da IBM
local nSeqIBM		:= 0					// Sequencial da IBM
Local cSerIBMIni    := ''	 				// Numero de serie inicial
Local cSerIBMFim    := ''	 				// Numero de serie final

// Acessa tabela de proeduto (SB1) 
DbselectArea("SB1")
Dbsetorder(1)
Dbgotop()
If Dbseek(xFilial("SB1")+cProduto)
     
	// Valida se produto controla numero de serie
	If sb1->B1_CONNSE <> "1"
		Return
	Endif
           
	if sb1->b1_xseribm == 'S'
		lSerIBM		:= .t.
		cPartNum	:= if(empty(sb1->b1_xparnum),'XXXXXXX',alltrim(sb1->b1_xparnum))
	endif

Else
    
	// Produto nao encontrado na SB1
	Aviso("Atencao","Produto nao encontrado no cadastro de produtos (SB1). Informe o ADM do sistema deste erro!!!",{"Ok"},2)
	Return    

Endif  

// Acessa tabela de numero de serie (SZB)
DbselectArea("SZF")
Dbsetorder(1)	// Filial + Num. Op + Item + Sequencia
Dbgotop()
If Dbseek(xFilial("SZF")+cNumOp+cItemOp+cSequOp)

	// OP com numero de serie ja gerados
	Aviso("Atenção","OP com numeros de serie ja gerados...",{"Ok"},2)  
	Return

Else

	Dbsetorder(2)	// Filial + Num Serie
	Dbgotop()	
	
    // Ultimo registro
	DBGoBottom()

	// Busca ultimo numero de serie
	While ! Eof()

   		nNumSerUlt := substr(cValToChar(szf->ZF_NUMSER),5,6)
    	Dbskip()
        
    Enddo
	
Endif

cAno		:= substr(dtos(dDatabase),3,2)
cSemana		:= u__semana(dDatabase,'C',2)

if lSerIBM
	cNumSerIBM	:= '5S2'+cPartNum+'BR'+cCodEmIBM+cAno+cSemana+'M'

	dbsetorder(12)	// filial + produto + serial IBM
	if dbseek(xfilial()+cProduto+cNumSerIBM)
		
	    while !eof() .and. substr(szf->zf_seribm,1,19) == cNumSerIBM
	    	nSeqIBM++
	    	dbskip()
	    enddo
	
	endif

endif

// Gera dados para gravacao
For nCont := 1 To nQuant

	// Numeros de serie do intervalo
	xNumSerUlt	:= strzero((val(nNumSerUlt) + 1),6)
	nNumSerUlt	:= if (len(xNumSerUlt) == 7, '000000',xNumSerUlt)
	nNumSer 	:= val(cAno+cSemana+nNumSerUlt)

	// Primeiro numero de serie
	If nCont == 1 
		nNumSerIni 	:= val(cAno+cSemana+nNumSerUlt)
		cSerIBMIni	:= if(empty(cNumSerIBM),'',cNumSerIBM+strzero((nCont+nSeqIBM),3))
	// Ultimo numero de serie
	elseIf nCont == nQuant 
		nNumSerFim 	:= val(cAno+cSemana+nNumSerUlt)
		cSerIBMFim	:= if(empty(cNumSerIBM),'',cNumSerIBM+strzero((nCont+nSeqIBM),3))
	Endif
	
	// Armazena dados para gravacao
	AADD(aDados,{	cProduto,;	// Produto
					cNumOp,;	// Numero OP	
					cItemOp,;	// Item OP
					cSequOp,;   // Sequencia OP
					dEmiOP,;    // Emissao OP
					nNumSer,;   // Numero serie
					if(empty(cNumSerIBM),'',cNumSerIBM+strzero((nCont+nSeqIBM),3)),;	// Serial IBM
					'ORDEM DE PRODUCAO'})
Next

// Gravacao dos dados
For nCont := 1 To Len(aDados)

	// Gravacao dos dados
	Reclock("SZF",.T.)
	
		szf->ZF_FILIAL	:= xFilial("SZF")
		szf->ZF_PRODUTO	:= aDados[nCont,1]
		szf->ZF_DESC	:= POSICIONE("SB1",1,xFilial("SB1")+aDados[nCont][1],"B1_DESC")
		szf->ZF_NUM		:= aDados[nCont,2]
		szf->ZF_ITEM	:= aDados[nCont,3]
		szf->ZF_SEQUEN	:= aDados[nCont,4]
		szf->ZF_EMISOP	:= aDados[nCont,5]
		szf->ZF_NUMSER	:= aDados[nCont,6]
		szf->zf_seribm	:= aDados[nCont,7]
		
		if valtype('SZF->ZF_OBS') # 'U'
			szf->zf_obs		:= aDados[nCont,8]
		ENDIF

	Msunlock() 

Next   

// Aviso de geracao
Aviso("Atenção","Foi gerados numeros de serie de " + Alltrim(Str(nNumSerIni)) + " ate " + Alltrim(Str(nNumSerFim)) + " para o produto desta OP!!!",{"Ok"},3)

// Gravacao dos campos Num. Serie Ini. e Num. Serie Fim da tabela SC2
Dbselectarea("SC2")

Reclock("SC2",.F.)
          
	SC2->C2_NUSEIN := nNumSerIni 
	SC2->C2_NUSEFI := nNumSerFim
	SC2->C2_seribmi:= cSerIBMIni
	SC2->C2_seribmf:= cSerIBMFim

Msunlock()

Return 