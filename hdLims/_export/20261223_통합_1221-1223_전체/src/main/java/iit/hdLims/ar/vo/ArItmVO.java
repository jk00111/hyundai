package iit.hdLims.ar.vo;

import java.util.List;

import iit.hdLims.cm.vo.CommonVO;
import iit.hdLims.util.JacksonView;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonView;

/**
 * 실험 의뢰_시료_시험항목
 * */
@JsonIgnoreProperties(ignoreUnknown=true)
public class ArItmVO extends CommonVO {
	@JsonView(JacksonView.Pulbic.class)
    private String reqNo           ; /* 의뢰번호                 VARCHAR2(9)    */
	@JsonView(JacksonView.Pulbic.class)
	private String smpNo           ; /* 시료번호                 VARCHAR2(13)   */
	@JsonView(JacksonView.Pulbic.class)
	private Integer   itmSeq       ; /* 시험항목순번             NUMBER(22)     */

	private String labCd           ; /* 연구소부서코드           VARCHAR2(1)    */
    private Integer   testMthIdx   ; /* 실험방법IDX              NUMBER(22)     */
    private String itmCd           ; /* 시험항목코드             VARCHAR2(6)    */
    private Integer   fileId       ; /* 분석일지첨부파일ID       NUMBER(22)     */
    private Integer   mcrnDiarIdx  ; /* 표준균주분석일지IDX      NUMBER(22)     */
    private String repsItmCd       ; /* 대표시험항목코드         VARCHAR2(6)    */
    private String repsItmNm       ; /* 대표시험항목명           VARCHAR2(200)  */
    private String dtlItmYn        ; /* 상세시험험항목YN_N없음   VARCHAR2(1)    */
    private String itmNm           ; /* 시험항목명               VARCHAR2(200)  */
    private String rstId           ; /* 결과등록자ID             VARCHAR2(20)   */
    private String rstNm           ; /* 결과등록자명-담당자 */
    private String rstDate         ; /* 결과등록일시             DATE(7)        */
    private String piamKorNm       ; /* 단서조항명               VARCHAR2(500)  */
    private String sorc            ; /* 출처                     VARCHAR2(4000) */
    private String specVal         ; /* 기준규격                 VARCHAR2(100)  */
    private String jdgFomCd        ; /* 판정형식L25              VARCHAR2(7)    */
    private String choicFit        ; /* 선택형적합L28            VARCHAR2(100)  */
    private String choicImpropt    ; /* 선택형부적합L28          VARCHAR2(100)  */
    private String mcrn2m          ; /* 미생물2M (판정기준)-허용기준      VARCHAR2(100)  */
    private String mcrn2n          ; /* 미생물2N (분석횟수)-검사시료수      VARCHAR2(100)  */
    private String mcrn2c          ; /* 미생물2C (부적합허용수치)-최대허용시료수 VARCHAR2(100)  */
    private String mcrn3m          ; /* 미생물3M (미생물 최대허용치)-최대허용한계치 VARCHAR2(100)  */
    private String mxmmVal         ; /* 상한값                   VARCHAR2(100)  */
    private String mxmmSe          ; /* 상한구분L27              VARCHAR2(7)    */
    private String mimmVal         ; /* 하한값                   VARCHAR2(100)  */
    private String mimmSe          ; /* 하한구부L26              VARCHAR2(7)    */
    private Integer   valdManli    ; /* 유효자리                 NUMBER(22)     */
    private String itmJdg          ; /* 항목판정L11              VARCHAR2(6)    */
    private String rstVal          ; /* 결과값                   VARCHAR2(100)  */
    private String markVal         ; /* 표기값                   VARCHAR2(100)  */
    private String unitNm          ; /* 단위명                   VARCHAR2(500)  */
    private String unitCd          ; /* 단위코드                 VARCHAR2(6)    */
    private String chngId          ; /* 최종수정자ID             VARCHAR2(20)   */
    private String chngDate        ; /* 최종수정일시             DATE(7)        */
    private String stdrSe          ; /*                          VARCHAR2(6)    */
    private Integer   itmFee       ; /*                          NUMBER(22)     */
    private String intmCd          ; /*  실험장비L34 */

    private Integer repsItmCnt;

    private String rstCnfmYn; /* 결과확인여부 */

    private String smpNm;

    private String skilId;

    private String testMths; /* 항목별 시험항목*/
    private String brofcId; /* 점 담당자*/

    private List<ArItmReptitVO> reptitLst; /* 반복실험결과 목록*/

    private Integer popNum; //결과입력진행상황 팝업구분 1:결과확인, 2:반려

    private String rdmsId;

    private String itmGrpSeq; //시험항목그룹번호(대표상세)

    private Integer itmOrder;

    private String reqTitle, prdlstNm, reqDt, smpJdg, reqDtStr, reqDtEnd, smpRm, wisCd, apprRgtDate;
    private String smpQy;
	private String smpUnit;
	private String mnfct;
	private String reqSe1, reqSe2, reqSe3; // 의뢰구분(대/중/소분류) 검색 조건 (세부조회)
	private String smpEntpNm; // 시료업체명 검색 조건 (세부조회)


	/**
	 * @return the reqSe1
	 */
	public String getReqSe1() {
		return reqSe1;
	}
	/**
	 * @param reqSe1 the reqSe1 to set
	 */
	public void setReqSe1(String reqSe1) {
		this.reqSe1 = reqSe1;
	}
	/**
	 * @return the reqSe2
	 */
	public String getReqSe2() {
		return reqSe2;
	}
	/**
	 * @param reqSe2 the reqSe2 to set
	 */
	public void setReqSe2(String reqSe2) {
		this.reqSe2 = reqSe2;
	}
	/**
	 * @return the reqSe3
	 */
	public String getReqSe3() {
		return reqSe3;
	}
	/**
	 * @param reqSe3 the reqSe3 to set
	 */
	public void setReqSe3(String reqSe3) {
		this.reqSe3 = reqSe3;
	}
	/**
	 * @return the smpEntpNm
	 */
	public String getSmpEntpNm() {
		return smpEntpNm;
	}
	/**
	 * @param smpEntpNm the smpEntpNm to set
	 */
	public void setSmpEntpNm(String smpEntpNm) {
		this.smpEntpNm = smpEntpNm;
	}
    /**
	 * @return the mnfct
	 */
	public String getMnfct() {
		return mnfct;
	}
	/**
	 * @param mnfct the mnfct to set
	 */
	public void setMnfct(String mnfct) {
		this.mnfct = mnfct;
	}
	/**
	 * @return the smpQy
	 */
	public String getSmpQy() {
		return smpQy;
	}
	/**
	 * @param smpQy the smpQy to set
	 */
	public void setSmpQy(String smpQy) {
		this.smpQy = smpQy;
	}
	/**
	 * @return the smpUnit
	 */
	public String getSmpUnit() {
		return smpUnit;
	}
	/**
	 * @param smpUnit the smpUnit to set
	 */
	public void setSmpUnit(String smpUnit) {
		this.smpUnit = smpUnit;
	}

    /**
	 * @return the apprRgtDate
	 */
	public String getApprRgtDate() {
		return apprRgtDate;
	}
	/**
	 * @param apprRgtDate the apprRgtDate to set
	 */
	public void setApprRgtDate(String apprRgtDate) {
		this.apprRgtDate = apprRgtDate;
	}
	/**
	 * @return the wisCd
	 */
	public String getWisCd() {
		return wisCd;
	}
	/**
	 * @param wisCd the wisCd to set
	 */
	public void setWisCd(String wisCd) {
		this.wisCd = wisCd;
	}
	/**
	 * @return the uncrt
	 */
	public String getUncrt() {
		return uncrt;
	}
	/**
	 * @param uncrt the uncrt to set
	 */
	public void setUncrt(String uncrt) {
		this.uncrt = uncrt;
	}
	private String uncrt; //측정불확도

	/**
	 * @return the reqDtStr
	 */
	public String getReqDtStr() {
		return reqDtStr;
	}
	/**
	 * @param reqDtStr the reqDtStr to set
	 */
	public void setReqDtStr(String reqDtStr) {
		this.reqDtStr = reqDtStr;
	}
	/**
	 * @return the reqDtEnd
	 */
	public String getReqDtEnd() {
		return reqDtEnd;
	}
	/**
	 * @param reqDtEnd the reqDtEnd to set
	 */
	public void setReqDtEnd(String reqDtEnd) {
		this.reqDtEnd = reqDtEnd;
	}
	/**
	 * @return the reqTitle
	 */
	public String getReqTitle() {
		return reqTitle;
	}
	/**
	 * @param reqTitle the reqTitle to set
	 */
	public void setReqTitle(String reqTitle) {
		this.reqTitle = reqTitle;
	}
	/**
	 * @return the prdlstNm
	 */
	public String getPrdlstNm() {
		return prdlstNm;
	}
	/**
	 * @param prdlstNm the prdlstNm to set
	 */
	public void setPrdlstNm(String prdlstNm) {
		this.prdlstNm = prdlstNm;
	}
	/**
	 * @return the reqDt
	 */
	public String getReqDt() {
		return reqDt;
	}
	/**
	 * @param reqDt the reqDt to set
	 */
	public void setReqDt(String reqDt) {
		this.reqDt = reqDt;
	}
	/**
	 * @return the smpJdg
	 */
	public String getSmpJdg() {
		return smpJdg;
	}
	/**
	 * @param smpJdg the smpJdg to set
	 */
	public void setSmpJdg(String smpJdg) {
		this.smpJdg = smpJdg;
	}
	/**
	 * @return the smpNo
	 */
	public String getSmpNo() {
		return smpNo;
	}
	/**
	 * @param smpNo the smpNo to set
	 */
	public void setSmpNo(String smpNo) {
		this.smpNo = smpNo;
	}
	/**
	 * @return the reqNo
	 */
	public String getReqNo() {
		return reqNo;
	}
	/**
	 * @param reqNo the reqNo to set
	 */
	public void setReqNo(String reqNo) {
		this.reqNo = reqNo;
	}
	/**
	 * @return the itmSeq
	 */
	public Integer getItmSeq() {
		return itmSeq;
	}
	/**
	 * @param itmSeq the itmSeq to set
	 */
	public void setItmSeq(Integer itmSeq) {
		this.itmSeq = itmSeq;
	}
	/**
	 * @return the labCd
	 */
	public String getLabCd() {
		return labCd;
	}
	/**
	 * @param labCd the labCd to set
	 */
	public void setLabCd(String labCd) {
		this.labCd = labCd;
	}
	/**
	 * @return the testMthIdx
	 */
	public Integer getTestMthIdx() {
		return testMthIdx;
	}
	/**
	 * @param testMthIdx the testMthIdx to set
	 */
	public void setTestMthIdx(Integer testMthIdx) {
		this.testMthIdx = testMthIdx;
	}

	/**
	 * @return the itmCd
	 */
	public String getItmCd() {
		return itmCd;
	}
	/**
	 * @param itmCd the itmCd to set
	 */
	public void setItmCd(String itmCd) {
		this.itmCd = itmCd;
	}
	/**
	 * @return the fileId
	 */
	public Integer getFileId() {
		return fileId;
	}
	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(Integer fileId) {
		this.fileId = fileId;
	}
	/**
	 * @return the mcrnDiarIdx
	 */
	public Integer getMcrnDiarIdx() {
		return mcrnDiarIdx;
	}
	/**
	 * @param mcrnDiarIdx the mcrnDiarIdx to set
	 */
	public void setMcrnDiarIdx(Integer mcrnDiarIdx) {
		this.mcrnDiarIdx = mcrnDiarIdx;
	}
	/**
	 * @return the repsItmCd
	 */
	public String getRepsItmCd() {
		return repsItmCd;
	}
	/**
	 * @param repsItmCd the repsItmCd to set
	 */
	public void setRepsItmCd(String repsItmCd) {
		this.repsItmCd = repsItmCd;
	}
	/**
	 * @return the repsItmNm
	 */
	public String getRepsItmNm() {
		return repsItmNm;
	}
	/**
	 * @param repsItmNm the repsItmNm to set
	 */
	public void setRepsItmNm(String repsItmNm) {
		this.repsItmNm = repsItmNm;
	}
	/**
	 * @return the dtlItmYn
	 */
	public String getDtlItmYn() {
		return dtlItmYn;
	}
	/**
	 * @param dtlItmYn the dtlItmYn to set
	 */
	public void setDtlItmYn(String dtlItmYn) {
		this.dtlItmYn = dtlItmYn;
	}
	/**
	 * @return the itmNm
	 */
	public String getItmNm() {
		return itmNm;
	}
	/**
	 * @param itmNm the itmNm to set
	 */
	public void setItmNm(String itmNm) {
		this.itmNm = itmNm;
	}
	/**
	 * @return the rstId
	 */
	public String getRstId() {
		return rstId;
	}
	/**
	 * @param rstId the rstId to set
	 */
	public void setRstId(String rstId) {
		this.rstId = rstId;
	}
	/**
	 * @return the rstDate
	 */
	public String getRstDate() {
		return rstDate;
	}
	/**
	 * @param rstDate the rstDate to set
	 */
	public void setRstDate(String rstDate) {
		this.rstDate = rstDate;
	}
	/**
	 * @return the piamKorNm
	 */
	public String getPiamKorNm() {
		return piamKorNm;
	}
	/**
	 * @param piamKorNm the piamKorNm to set
	 */
	public void setPiamKorNm(String piamKorNm) {
		this.piamKorNm = piamKorNm;
	}
	/**
	 * @return the sorc
	 */
	public String getSorc() {
		return sorc;
	}
	/**
	 * @param sorc the sorc to set
	 */
	public void setSorc(String sorc) {
		this.sorc = sorc;
	}
	/**
	 * @return the specVal
	 */
	public String getSpecVal() {
		return specVal;
	}
	/**
	 * @param specVal the specVal to set
	 */
	public void setSpecVal(String specVal) {
		this.specVal = specVal;
	}
	/**
	 * @return the jdgFomCd
	 */
	public String getJdgFomCd() {
		return jdgFomCd;
	}
	/**
	 * @param jdgFomCd the jdgFomCd to set
	 */
	public void setJdgFomCd(String jdgFomCd) {
		this.jdgFomCd = jdgFomCd;
	}
	/**
	 * @return the choicFit
	 */
	public String getChoicFit() {
		return choicFit;
	}
	/**
	 * @param choicFit the choicFit to set
	 */
	public void setChoicFit(String choicFit) {
		this.choicFit = choicFit;
	}
	/**
	 * @return the choicImpropt
	 */
	public String getChoicImpropt() {
		return choicImpropt;
	}
	/**
	 * @param choicImpropt the choicImpropt to set
	 */
	public void setChoicImpropt(String choicImpropt) {
		this.choicImpropt = choicImpropt;
	}
	/**
	 * @return the mcrn2m
	 */
	public String getMcrn2m() {
		return mcrn2m;
	}
	/**
	 * @param mcrn2m the mcrn2m to set
	 */
	public void setMcrn2m(String mcrn2m) {
		this.mcrn2m = mcrn2m;
	}
	/**
	 * @return the mcrn2n
	 */
	public String getMcrn2n() {
		return mcrn2n;
	}
	/**
	 * @param mcrn2n the mcrn2n to set
	 */
	public void setMcrn2n(String mcrn2n) {
		this.mcrn2n = mcrn2n;
	}
	/**
	 * @return the mcrn2c
	 */
	public String getMcrn2c() {
		return mcrn2c;
	}
	/**
	 * @param mcrn2c the mcrn2c to set
	 */
	public void setMcrn2c(String mcrn2c) {
		this.mcrn2c = mcrn2c;
	}
	/**
	 * @return the mcrn3m
	 */
	public String getMcrn3m() {
		return mcrn3m;
	}
	/**
	 * @param mcrn3m the mcrn3m to set
	 */
	public void setMcrn3m(String mcrn3m) {
		this.mcrn3m = mcrn3m;
	}
	/**
	 * @return the mxmmVal
	 */
	public String getMxmmVal() {
		return mxmmVal;
	}
	/**
	 * @param mxmmVal the mxmmVal to set
	 */
	public void setMxmmVal(String mxmmVal) {
		this.mxmmVal = mxmmVal;
	}
	/**
	 * @return the mxmmSe
	 */
	public String getMxmmSe() {
		return mxmmSe;
	}
	/**
	 * @param mxmmSe the mxmmSe to set
	 */
	public void setMxmmSe(String mxmmSe) {
		this.mxmmSe = mxmmSe;
	}
	/**
	 * @return the mimmVal
	 */
	public String getMimmVal() {
		return mimmVal;
	}
	/**
	 * @param mimmVal the mimmVal to set
	 */
	public void setMimmVal(String mimmVal) {
		this.mimmVal = mimmVal;
	}
	/**
	 * @return the mimmSe
	 */
	public String getMimmSe() {
		return mimmSe;
	}
	/**
	 * @param mimmSe the mimmSe to set
	 */
	public void setMimmSe(String mimmSe) {
		this.mimmSe = mimmSe;
	}
	/**
	 * @return the valdManli
	 */
	public Integer getValdManli() {
		return valdManli;
	}
	/**
	 * @param valdManli the valdManli to set
	 */
	public void setValdManli(Integer valdManli) {
		this.valdManli = valdManli;
	}
	/**
	 * @return the itmJdg
	 */
	public String getItmJdg() {
		return itmJdg;
	}
	/**
	 * @param itmJdg the itmJdg to set
	 */
	public void setItmJdg(String itmJdg) {
		this.itmJdg = itmJdg;
	}
	/**
	 * @return the rstVal
	 */
	public String getRstVal() {
		return rstVal;
	}
	/**
	 * @param rstVal the rstVal to set
	 */
	public void setRstVal(String rstVal) {
		this.rstVal = rstVal;
	}
	/**
	 * @return the markVal
	 */
	public String getMarkVal() {
		return markVal;
	}
	/**
	 * @param markVal the markVal to set
	 */
	public void setMarkVal(String markVal) {
		this.markVal = markVal;
	}
	/**
	 * @return the unitNm
	 */
	public String getUnitNm() {
		return unitNm;
	}
	/**
	 * @param unitNm the unitNm to set
	 */
	public void setUnitNm(String unitNm) {
		this.unitNm = unitNm;
	}
	/**
	 * @return the unitCd
	 */
	public String getUnitCd() {
		return unitCd;
	}
	/**
	 * @param unitCd the unitCd to set
	 */
	public void setUnitCd(String unitCd) {
		this.unitCd = unitCd;
	}
	/**
	 * @return the chngId
	 */
	public String getChngId() {
		return chngId;
	}
	/**
	 * @param chngId the chngId to set
	 */
	public void setChngId(String chngId) {
		this.chngId = chngId;
	}
	/**
	 * @return the chngDate
	 */
	public String getChngDate() {
		return chngDate;
	}
	/**
	 * @param chngDate the chngDate to set
	 */
	public void setChngDate(String chngDate) {
		this.chngDate = chngDate;
	}
	/**
	 * @return the stdrSe
	 */
	public String getStdrSe() {
		return stdrSe;
	}
	/**
	 * @param stdrSe the stdrSe to set
	 */
	public void setStdrSe(String stdrSe) {
		this.stdrSe = stdrSe;
	}
	/**
	 * @return the itmFee
	 */
	public Integer getItmFee() {
		return itmFee;
	}
	/**
	 * @param itmFee the itmFee to set
	 */
	public void setItmFee(Integer itmFee) {
		this.itmFee = itmFee;
	}
	/**
	 * @return the skilId
	 */
	public String getSkilId() {
		return skilId;
	}
	/**
	 * @param skilId the skilId to set
	 */
	public void setSkilId(String skilId) {
		this.skilId = skilId;
	}
	/**
	 * @return the smpNm
	 */
	public String getSmpNm() {
		return smpNm;
	}
	/**
	 * @param smpNm the smpNm to set
	 */
	public void setSmpNm(String smpNm) {
		this.smpNm = smpNm;
	}
	/**
	 * @return the rstCnfmYn
	 */
	public String getRstCnfmYn() {
		return rstCnfmYn;
	}
	/**
	 * @param rstCnfmYn the rstCnfmYn to set
	 */
	public void setRstCnfmYn(String rstCnfmYn) {
		this.rstCnfmYn = rstCnfmYn;
	}
	/**
	 * @return the intmCd
	 */
	public String getIntmCd() {
		return intmCd;
	}
	/**
	 * @param intmCd the intmCd to set
	 */
	public void setIntmCd(String intmCd) {
		this.intmCd = intmCd;
	}
	/**
	 * @return the testMths
	 */
	public String getTestMths() {
		return testMths;
	}
	/**
	 * @param testMths the testMths to set
	 */
	public void setTestMths(String testMths) {
		this.testMths = testMths;
	}
	/**
	 * @return the repsItmCnt
	 */
	public Integer getRepsItmCnt() {
		return repsItmCnt;
	}
	/**
	 * @param repsItmCnt the repsItmCnt to set
	 */
	public void setRepsItmCnt(Integer repsItmCnt) {
		this.repsItmCnt = repsItmCnt;
	}
	/**
	 * @return the rstNm
	 */
	public String getRstNm() {
		return rstNm;
	}
	/**
	 * @param rstNm the rstNm to set
	 */
	public void setRstNm(String rstNm) {
		this.rstNm = rstNm;
	}
	/**
	 * @return the brofcId
	 */
	public String getBrofcId() {
		return brofcId;
	}
	/**
	 * @param brofcId the brofcId to set
	 */
	public void setBrofcId(String brofcId) {
		this.brofcId = brofcId;
	}
	/**
	 * @return the reptitLst
	 */
	public List<ArItmReptitVO> getReptitLst() {
		return reptitLst;
	}
	/**
	 * @param reptitLst the reptitLst to set
	 */
	public void setReptitLst(List<ArItmReptitVO> reptitLst) {
		this.reptitLst = reptitLst;
	}
	/**
	 * @return the popNum
	 */
	public Integer getPopNum() {
		return popNum;
	}
	/**
	 * @param popNum the popNum to set
	 */
	public void setPopNum(Integer popNum) {
		this.popNum = popNum;
	}
	/**
	 * @return the rdmsId
	 */
	public String getRdmsId() {
		return rdmsId;
	}
	/**
	 * @param rdmsId the rdmsId to set
	 */
	public void setRdmsId(String rdmsId) {
		this.rdmsId = rdmsId;
	}
	/**
	 * @return the itmGrpSeq
	 */
	public String getItmGrpSeq() {
		return itmGrpSeq;
	}
	/**
	 * @param itmGrpSeq the itmGrpSeq to set
	 */
	public void setItmGrpSeq(String itmGrpSeq) {
		this.itmGrpSeq = itmGrpSeq;
	}
	/**
	 * @return the itmOrder
	 */
	public Integer getItmOrder() {
		return itmOrder;
	}
	/**
	 * @param itmOrder the itmOrder to set
	 */
	public void setItmOrder(Integer itmOrder) {
		this.itmOrder = itmOrder;
	}
	/**
	 * @return the smpRm
	 */
	public String getSmpRm() {
		return smpRm;
	}
	/**
	 * @param smpRm the smpRm to set
	 */
	public void setSmpRm(String smpRm) {
		this.smpRm = smpRm;
	}


}
