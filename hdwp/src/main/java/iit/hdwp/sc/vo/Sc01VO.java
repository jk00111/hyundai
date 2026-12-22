package iit.hdwp.sc.vo;

import java.util.List;

import iit.hdwp.cm.vo.CodeVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sc01VO extends CodeVO{

	private String checkId, checkNm, subject;
	private String month, week;
	private String brandMstCd, brandNm, deptNm;

	/*detail*/
	private String depth, chekItmNm, chekTyCd, chekTyNm, lrankLvlYn, chekRegSeq, chekItmDmarkVal, chekRmkDesc;
	private String chekItmJ1LvlCd, chekItmJ2LvlCd, chekItmJ3LvlCd, chekItmJ4LvlCd, chekItmJ5LvlCd;
	private String chekTotscVal, chekEvalFgCd, chekItmScore, chekTpFgCd;
	private String chekDt, chekObjCd, chekObjSeq, chekProgsSeq, chekEvalFgDtlCd;

	private String saveType, addImg, keyValue, imgId, chekResultScore, imgYn;

	//save
	private List<Sc01VO> saveSc01VOLst;

	//시작일시, 종료일시
	private String chekStHhmi, chekEndHhmi;

	//brand
	private String brandCd, brofc, brofcNm, brandTeamNm, brandTeam;

	//점검수행확인자
	private String chekPerfmCnfmerDeptNm, chekPerfmCnfmerPositNm, chekPerfmCnfmerNm;

	//개선사항, 개선사항
	private String chekPointDesc, chekImproDesc;

	//점검수행진행단계정보
	private String chekProgsStepCd, chekProgsStatCd, chekResultRegYn;
	private String chekPerfmCfmDt, chekPerfmCfmerId, chekPerfmCfmerNm;

	//수검자
	private String limsId, limsNm, crterId, drtoprYn;

	//고위험군 여부
	private String highRiskYn;
	private List<String> highRiskCd;
	//영업의 종류
	private String banKnd, banKndNm;
	private String roleNo;
	//첨부파일
	private String fileId;

	//항목 (수)
	private String itemNum;
    private String chekEvalFgDtlNm;
	/**
	 * @return the itemNum
	 */
	public String getItemNum() {
		return itemNum;
	}


	/**
	 * @param itemNum the itemNum to set
	 */
	public void setItemNum(String itemNum) {
		this.itemNum = itemNum;
	}


	/**
	 * @return the fileId
	 */
	public String getFileId() {
		return fileId;
	}


	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(String fileId) {
		this.fileId = fileId;
	}


	/**
	 * @return the highRiskCd
	 */
	public List<String> getHighRiskCd() {
		return highRiskCd;
	}


	/**
	 * @param highRiskCd the highRiskCd to set
	 */
	public void setHighRiskCd(List<String> highRiskCd) {
		this.highRiskCd = highRiskCd;
	}


	/**
	 * @return the drtoprYn
	 */
	public String getDrtoprYn() {
		return drtoprYn;
	}


	/**
	 * @return the highRiskYn
	 */
	public String getHighRiskYn() {
		return highRiskYn;
	}


	/**
	 * @param highRiskYn the highRiskYn to set
	 */
	public void setHighRiskYn(String highRiskYn) {
		this.highRiskYn = highRiskYn;
	}


	/**
	 * @param drtoprYn the drtoprYn to set
	 */
	public void setDrtoprYn(String drtoprYn) {
		this.drtoprYn = drtoprYn;
	}

	//search checkDt
	private String chekDt1, chekDt2;

	//점검일자 수정 시 변경 전 점검일자
	private String orgChekDt;

	//공통코드 조회시 파라미터 값
	private String comCd, keyCode;

	//협력사명
	private String chekObjNm;

	private String labSeYn;

	//이미지 설명 부분
	private String chekImgExplnDesc, itmSeq;

	private String viewType, chekItmLvlVal, limsDeptNm;

	//통계
	private String codeName, cnt1, cnt2, cnt3, cnt4, cnt5, cnt6, cnt7, cnt8, cnt9, cnt10, cnt11, cnt12, year;

	//조회조건 넘김
	private String sChekDt1, sChekDt2, sBrofc, sBrandNm, sChekTyCd;

	private String stepperDt;
	/**
	 * @return the stepperDt
	 */
	public String getStepperDt() {
		return stepperDt;
	}

	/**
	 * @param stepperDt the stepperDt to set
	 */
	public void setStepperDt(String stepperDt) {
		this.stepperDt = stepperDt;
	}

	/**
	 * @return the sChekDt1
	 */
	public String getsChekDt1() {
		return sChekDt1;
	}

	/**
	 * @param sChekDt1 the sChekDt1 to set
	 */
	public void setsChekDt1(String sChekDt1) {
		this.sChekDt1 = sChekDt1;
	}

	/**
	 * @return the sChekDt2
	 */
	public String getsChekDt2() {
		return sChekDt2;
	}

	/**
	 * @param sChekDt2 the sChekDt2 to set
	 */
	public void setsChekDt2(String sChekDt2) {
		this.sChekDt2 = sChekDt2;
	}

	/**
	 * @return the sBrofc
	 */
	public String getsBrofc() {
		return sBrofc;
	}

	/**
	 * @param sBrofc the sBrofc to set
	 */
	public void setsBrofc(String sBrofc) {
		this.sBrofc = sBrofc;
	}

	/**
	 * @return the sBrandNm
	 */
	public String getsBrandNm() {
		return sBrandNm;
	}

	/**
	 * @param sBrandNm the sBrandNm to set
	 */
	public void setsBrandNm(String sBrandNm) {
		this.sBrandNm = sBrandNm;
	}

	/**
	 * @return the sChekTyCd
	 */
	public String getsChekTyCd() {
		return sChekTyCd;
	}

	/**
	 * @param sChekTyCd the sChekTyCd to set
	 */
	public void setsChekTyCd(String sChekTyCd) {
		this.sChekTyCd = sChekTyCd;
	}

	/**
	 * @return the brandTeamNm
	 */
	public String getBrandTeamNm() {
		return brandTeamNm;
	}

	/**
	 * @param brandTeamNm the brandTeamNm to set
	 */
	public void setBrandTeamNm(String brandTeamNm) {
		this.brandTeamNm = brandTeamNm;
	}

	public String getBrandTeam() {
		return brandTeam;
	}


	public void setBrandTeam(String brandTeam) {
		this.brandTeam = brandTeam;
	}

	/**
	 * @return the year
	 */
	public String getYear() {
		return year;
	}

	/**
	 * @param year the year to set
	 */
	public void setYear(String year) {
		this.year = year;
	}

	/**
	 * @return the codeName
	 */
	public String getCodeName() {
		return codeName;
	}

	/**
	 * @param codeName the codeName to set
	 */
	public void setCodeName(String codeName) {
		this.codeName = codeName;
	}

	/**
	 * @return the cnt1
	 */
	public String getCnt1() {
		return cnt1;
	}

	/**
	 * @param cnt1 the cnt1 to set
	 */
	public void setCnt1(String cnt1) {
		this.cnt1 = cnt1;
	}

	/**
	 * @return the cnt2
	 */
	public String getCnt2() {
		return cnt2;
	}

	/**
	 * @param cnt2 the cnt2 to set
	 */
	public void setCnt2(String cnt2) {
		this.cnt2 = cnt2;
	}

	/**
	 * @return the cnt3
	 */
	public String getCnt3() {
		return cnt3;
	}

	/**
	 * @param cnt3 the cnt3 to set
	 */
	public void setCnt3(String cnt3) {
		this.cnt3 = cnt3;
	}

	/**
	 * @return the cnt4
	 */
	public String getCnt4() {
		return cnt4;
	}

	/**
	 * @param cnt4 the cnt4 to set
	 */
	public void setCnt4(String cnt4) {
		this.cnt4 = cnt4;
	}

	/**
	 * @return the cnt5
	 */
	public String getCnt5() {
		return cnt5;
	}

	/**
	 * @param cnt5 the cnt5 to set
	 */
	public void setCnt5(String cnt5) {
		this.cnt5 = cnt5;
	}

	/**
	 * @return the cnt6
	 */
	public String getCnt6() {
		return cnt6;
	}

	/**
	 * @param cnt6 the cnt6 to set
	 */
	public void setCnt6(String cnt6) {
		this.cnt6 = cnt6;
	}

	/**
	 * @return the cnt7
	 */
	public String getCnt7() {
		return cnt7;
	}

	/**
	 * @param cnt7 the cnt7 to set
	 */
	public void setCnt7(String cnt7) {
		this.cnt7 = cnt7;
	}

	/**
	 * @return the cnt8
	 */
	public String getCnt8() {
		return cnt8;
	}

	/**
	 * @param cnt8 the cnt8 to set
	 */
	public void setCnt8(String cnt8) {
		this.cnt8 = cnt8;
	}

	/**
	 * @return the cnt9
	 */
	public String getCnt9() {
		return cnt9;
	}

	/**
	 * @param cnt9 the cnt9 to set
	 */
	public void setCnt9(String cnt9) {
		this.cnt9 = cnt9;
	}

	/**
	 * @return the cnt10
	 */
	public String getCnt10() {
		return cnt10;
	}

	/**
	 * @param cnt10 the cnt10 to set
	 */
	public void setCnt10(String cnt10) {
		this.cnt10 = cnt10;
	}

	/**
	 * @return the cnt11
	 */
	public String getCnt11() {
		return cnt11;
	}

	/**
	 * @param cnt11 the cnt11 to set
	 */
	public void setCnt11(String cnt11) {
		this.cnt11 = cnt11;
	}

	/**
	 * @return the cnt12
	 */
	public String getCnt12() {
		return cnt12;
	}

	/**
	 * @param cnt12 the cnt12 to set
	 */
	public void setCnt12(String cnt12) {
		this.cnt12 = cnt12;
	}

	/**
	 * @return the chekTpFgCd
	 */
	public String getChekTpFgCd() {
		return chekTpFgCd;
	}

	/**
	 * @param chekTpFgCd the chekTpFgCd to set
	 */
	public void setChekTpFgCd(String chekTpFgCd) {
		this.chekTpFgCd = chekTpFgCd;
	}

	/**
	 * @return the limsDeptNm
	 */
	public String getLimsDeptNm() {
		return limsDeptNm;
	}

	/**
	 * @param limsDeptNm the limsDeptNm to set
	 */
	public void setLimsDeptNm(String limsDeptNm) {
		this.limsDeptNm = limsDeptNm;
	}

	/**
	 * @return the chekItmLvlVal
	 */
	public String getChekItmLvlVal() {
		return chekItmLvlVal;
	}

	/**
	 * @param chekItmLvlVal the chekItmLvlVal to set
	 */
	public void setChekItmLvlVal(String chekItmLvlVal) {
		this.chekItmLvlVal = chekItmLvlVal;
	}

	/**
	 * @return the viewType
	 */
	public String getViewType() {
		return viewType;
	}

	/**
	 * @param viewType the viewType to set
	 */
	public void setViewType(String viewType) {
		this.viewType = viewType;
	}

	/**
	 * @return the imgYn
	 */
	public String getImgYn() {
		return imgYn;
	}

	/**
	 * @param imgYn the imgYn to set
	 */
	public void setImgYn(String imgYn) {
		this.imgYn = imgYn;
	}

	/**
	 * @return the chekTyNm
	 */
	public String getChekTyNm() {
		return chekTyNm;
	}

	/**
	 * @param chekTyNm the chekTyNm to set
	 */
	public void setChekTyNm(String chekTyNm) {
		this.chekTyNm = chekTyNm;
	}

	/**
	 * @return the deptNm
	 */
	public String getDeptNm() {
		return deptNm;
	}

	/**
	 * @param deptNm the deptNm to set
	 */
	public void setDeptNm(String deptNm) {
		this.deptNm = deptNm;
	}

	/**
	 * @return the chekImgExplnDesc
	 */
	public String getChekImgExplnDesc() {
		return chekImgExplnDesc;
	}

	/**
	 * @param chekImgExplnDesc the chekImgExplnDesc to set
	 */
	public void setChekImgExplnDesc(String chekImgExplnDesc) {
		this.chekImgExplnDesc = chekImgExplnDesc;
	}

	/**
	 * @return the itmSeq
	 */
	public String getItmSeq() {
		return itmSeq;
	}

	/**
	 * @param itmSeq the itmSeq to set
	 */
	public void setItmSeq(String itmSeq) {
		this.itmSeq = itmSeq;
	}

	/**
	 * @return the labSeYn
	 */
	public String getLabSeYn() {
		return labSeYn;
	}

	/**
	 * @param labSeYn the labSeYn to set
	 */
	public void setLabSeYn(String labSeYn) {
		this.labSeYn = labSeYn;
	}

	/**
	 * @return the keyCode
	 */
	public String getKeyCode() {
		return keyCode;
	}

	/**
	 * @param keyCode the keyCode to set
	 */
	public void setKeyCode(String keyCode) {
		this.keyCode = keyCode;
	}

	/**
	 * @return the chekObjNm
	 */
	public String getChekObjNm() {
		return chekObjNm;
	}

	/**
	 * @param chekObjNm the chekObjNm to set
	 */
	public void setChekObjNm(String chekObjNm) {
		this.chekObjNm = chekObjNm;
	}

	/**
	 * @return the comCd
	 */
	public String getComCd() {
		return comCd;
	}

	/**
	 * @param comCd the comCd to set
	 */
	public void setComCd(String comCd) {
		this.comCd = comCd;
	}

	/**
	 * @return the chekDt1
	 */
	public String getChekDt1() {
		return chekDt1;
	}

	/**
	 * @param chekDt1 the chekDt1 to set
	 */
	public void setChekDt1(String chekDt1) {
		this.chekDt1 = chekDt1;
	}

	/**
	 * @return the chekDt2
	 */
	public String getChekDt2() {
		return chekDt2;
	}

	/**
	 * @param chekDt2 the chekDt2 to set
	 */
	public void setChekDt2(String chekDt2) {
		this.chekDt2 = chekDt2;
	}

	/**
	 * @return the orgChekDt
	 */
	public String getOrgChekDt() {
		return orgChekDt;
	}

	/**
	 * @param orgChekDt the orgChekDt to set
	 */
	public void setOrgChekDt(String orgChekDt) {
		this.orgChekDt = orgChekDt;
	}

	/**
	 * @return the checkId
	 */
	public String getCheckId() {
		return checkId;
	}

	/**
	 * @param checkId the checkId to set
	 */
	public void setCheckId(String checkId) {
		this.checkId = checkId;
	}

	/**
	 * @return the checkNm
	 */
	public String getCheckNm() {
		return checkNm;
	}

	/**
	 * @param checkNm the checkNm to set
	 */
	public void setCheckNm(String checkNm) {
		this.checkNm = checkNm;
	}

	/**
	 * @return the month
	 */
	public String getMonth() {
		return month;
	}

	/**
	 * @param month the month to set
	 */
	public void setMonth(String month) {
		this.month = month;
	}

	/**
	 * @return the week
	 */
	public String getWeek() {
		return week;
	}

	/**
	 * @param week the week to set
	 */
	public void setWeek(String week) {
		this.week = week;
	}

	/**
	 * @return the brandMstCd
	 */
	public String getBrandMstCd() {
		return brandMstCd;
	}

	/**
	 * @param brandMstCd the brandMstCd to set
	 */
	public void setBrandMstCd(String brandMstCd) {
		this.brandMstCd = brandMstCd;
	}

	/**
	 * @return the brandNm
	 */
	public String getBrandNm() {
		return brandNm;
	}

	/**
	 * @param brandNm the brandNm to set
	 */
	public void setBrandNm(String brandNm) {
		this.brandNm = brandNm;
	}

	/**
	 * @return the depth
	 */
	public String getDepth() {
		return depth;
	}

	/**
	 * @param depth the depth to set
	 */
	public void setDepth(String depth) {
		this.depth = depth;
	}

	/**
	 * @return the chekItmNm
	 */
	public String getChekItmNm() {
		return chekItmNm;
	}

	/**
	 * @param chekItmNm the chekItmNm to set
	 */
	public void setChekItmNm(String chekItmNm) {
		this.chekItmNm = chekItmNm;
	}

	/**
	 * @return the chekTyCd
	 */
	public String getChekTyCd() {
		return chekTyCd;
	}

	/**
	 * @param chekTyCd the chekTyCd to set
	 */
	public void setChekTyCd(String chekTyCd) {
		this.chekTyCd = chekTyCd;
	}

	/**
	 * @return the lrankLvlYn
	 */
	public String getLrankLvlYn() {
		return lrankLvlYn;
	}

	/**
	 * @param lrankLvlYn the lrankLvlYn to set
	 */
	public void setLrankLvlYn(String lrankLvlYn) {
		this.lrankLvlYn = lrankLvlYn;
	}

	/**
	 * @return the chekRegSeq
	 */
	public String getChekRegSeq() {
		return chekRegSeq;
	}

	/**
	 * @param chekRegSeq the chekRegSeq to set
	 */
	public void setChekRegSeq(String chekRegSeq) {
		this.chekRegSeq = chekRegSeq;
	}

	/**
	 * @return the chekItmDmarkVal
	 */
	public String getChekItmDmarkVal() {
		return chekItmDmarkVal;
	}

	/**
	 * @param chekItmDmarkVal the chekItmDmarkVal to set
	 */
	public void setChekItmDmarkVal(String chekItmDmarkVal) {
		this.chekItmDmarkVal = chekItmDmarkVal;
	}

	/**
	 * @return the chekRmkDesc
	 */
	public String getChekRmkDesc() {
		return chekRmkDesc;
	}

	/**
	 * @param chekRmkDesc the chekRmkDesc to set
	 */
	public void setChekRmkDesc(String chekRmkDesc) {
		this.chekRmkDesc = chekRmkDesc;
	}

	/**
	 * @return the chekItmJ1LvlCd
	 */
	public String getChekItmJ1LvlCd() {
		return chekItmJ1LvlCd;
	}

	/**
	 * @param chekItmJ1LvlCd the chekItmJ1LvlCd to set
	 */
	public void setChekItmJ1LvlCd(String chekItmJ1LvlCd) {
		this.chekItmJ1LvlCd = chekItmJ1LvlCd;
	}

	/**
	 * @return the chekItmJ2LvlCd
	 */
	public String getChekItmJ2LvlCd() {
		return chekItmJ2LvlCd;
	}

	/**
	 * @param chekItmJ2LvlCd the chekItmJ2LvlCd to set
	 */
	public void setChekItmJ2LvlCd(String chekItmJ2LvlCd) {
		this.chekItmJ2LvlCd = chekItmJ2LvlCd;
	}

	/**
	 * @return the chekItmJ3LvlCd
	 */
	public String getChekItmJ3LvlCd() {
		return chekItmJ3LvlCd;
	}

	/**
	 * @param chekItmJ3LvlCd the chekItmJ3LvlCd to set
	 */
	public void setChekItmJ3LvlCd(String chekItmJ3LvlCd) {
		this.chekItmJ3LvlCd = chekItmJ3LvlCd;
	}

	/**
	 * @return the chekItmJ4LvlCd
	 */
	public String getChekItmJ4LvlCd() {
		return chekItmJ4LvlCd;
	}

	/**
	 * @param chekItmJ4LvlCd the chekItmJ4LvlCd to set
	 */
	public void setChekItmJ4LvlCd(String chekItmJ4LvlCd) {
		this.chekItmJ4LvlCd = chekItmJ4LvlCd;
	}

	/**
	 * @return the chekItmJ5LvlCd
	 */
	public String getChekItmJ5LvlCd() {
		return chekItmJ5LvlCd;
	}

	/**
	 * @param chekItmJ5LvlCd the chekItmJ5LvlCd to set
	 */
	public void setChekItmJ5LvlCd(String chekItmJ5LvlCd) {
		this.chekItmJ5LvlCd = chekItmJ5LvlCd;
	}

	/**
	 * @return the chekTotscVal
	 */
	public String getChekTotscVal() {
		return chekTotscVal;
	}

	/**
	 * @param chekTotscVal the chekTotscVal to set
	 */
	public void setChekTotscVal(String chekTotscVal) {
		this.chekTotscVal = chekTotscVal;
	}

	/**
	 * @return the chekEvalFgCd
	 */
	public String getChekEvalFgCd() {
		return chekEvalFgCd;
	}

	/**
	 * @param chekEvalFgCd the chekEvalFgCd to set
	 */
	public void setChekEvalFgCd(String chekEvalFgCd) {
		this.chekEvalFgCd = chekEvalFgCd;
	}

	/**
	 * @return the chekItmScore
	 */
	public String getChekItmScore() {
		return chekItmScore;
	}

	/**
	 * @param chekItmScore the chekItmScore to set
	 */
	public void setChekItmScore(String chekItmScore) {
		this.chekItmScore = chekItmScore;
	}

	/**
	 * @return the chekDt
	 */
	public String getChekDt() {
		return chekDt;
	}

	/**
	 * @param chekDt the chekDt to set
	 */
	public void setChekDt(String chekDt) {
		this.chekDt = chekDt;
	}

	/**
	 * @return the chekObjCd
	 */
	public String getChekObjCd() {
		return chekObjCd;
	}

	/**
	 * @param chekObjCd the chekObjCd to set
	 */
	public void setChekObjCd(String chekObjCd) {
		this.chekObjCd = chekObjCd;
	}

	/**
	 * @return the chekObjSeq
	 */
	public String getChekObjSeq() {
		return chekObjSeq;
	}

	/**
	 * @param chekObjSeq the chekObjSeq to set
	 */
	public void setChekObjSeq(String chekObjSeq) {
		this.chekObjSeq = chekObjSeq;
	}

	/**
	 * @return the chekProgsSeq
	 */
	public String getChekProgsSeq() {
		return chekProgsSeq;
	}

	/**
	 * @param chekProgsSeq the chekProgsSeq to set
	 */
	public void setChekProgsSeq(String chekProgsSeq) {
		this.chekProgsSeq = chekProgsSeq;
	}

	/**
	 * @return the chekEvalFgDtlCd
	 */
	public String getChekEvalFgDtlCd() {
		return chekEvalFgDtlCd;
	}

	/**
	 * @param chekEvalFgDtlCd the chekEvalFgDtlCd to set
	 */
	public void setChekEvalFgDtlCd(String chekEvalFgDtlCd) {
		this.chekEvalFgDtlCd = chekEvalFgDtlCd;
	}

	/**
	 * @return the saveType
	 */
	public String getSaveType() {
		return saveType;
	}

	/**
	 * @param saveType the saveType to set
	 */
	public void setSaveType(String saveType) {
		this.saveType = saveType;
	}

	/**
	 * @return the addImg
	 */
	public String getAddImg() {
		return addImg;
	}

	/**
	 * @param addImg the addImg to set
	 */
	public void setAddImg(String addImg) {
		this.addImg = addImg;
	}

	/**
	 * @return the keyValue
	 */
	public String getKeyValue() {
		return keyValue;
	}

	/**
	 * @param keyValue the keyValue to set
	 */
	public void setKeyValue(String keyValue) {
		this.keyValue = keyValue;
	}

	/**
	 * @return the imgId
	 */
	public String getImgId() {
		return imgId;
	}

	/**
	 * @param imgId the imgId to set
	 */
	public void setImgId(String imgId) {
		this.imgId = imgId;
	}

	/**
	 * @return the chekResultScore
	 */
	public String getChekResultScore() {
		return chekResultScore;
	}

	/**
	 * @param chekResultScore the chekResultScore to set
	 */
	public void setChekResultScore(String chekResultScore) {
		this.chekResultScore = chekResultScore;
	}

	/**
	 * @return the saveSc01VOLst
	 */
	public List<Sc01VO> getSaveSc01VOLst() {
		return saveSc01VOLst;
	}

	/**
	 * @param saveSc01VOLst the saveSc01VOLst to set
	 */
	public void setSaveSc01VOLst(List<Sc01VO> saveSc01VOLst) {
		this.saveSc01VOLst = saveSc01VOLst;
	}

	/**
	 * @return the chekStHhmi
	 */
	public String getChekStHhmi() {
		return chekStHhmi;
	}

	/**
	 * @param chekStHhmi the chekStHhmi to set
	 */
	public void setChekStHhmi(String chekStHhmi) {
		this.chekStHhmi = chekStHhmi;
	}

	/**
	 * @return the chekEndHhmi
	 */
	public String getChekEndHhmi() {
		return chekEndHhmi;
	}

	/**
	 * @param chekEndHhmi the chekEndHhmi to set
	 */
	public void setChekEndHhmi(String chekEndHhmi) {
		this.chekEndHhmi = chekEndHhmi;
	}

	/**
	 * @return the brandCd
	 */
	public String getBrandCd() {
		return brandCd;
	}

	/**
	 * @param brandCd the brandCd to set
	 */
	public void setBrandCd(String brandCd) {
		this.brandCd = brandCd;
	}

	/**
	 * @return the brofc
	 */
	public String getBrofc() {
		return brofc;
	}

	/**
	 * @param brofc the brofc to set
	 */
	public void setBrofc(String brofc) {
		this.brofc = brofc;
	}

	/**
	 * @return the brofcNm
	 */
	public String getBrofcNm() {
		return brofcNm;
	}

	/**
	 * @param brofcNm the brofcNm to set
	 */
	public void setBrofcNm(String brofcNm) {
		this.brofcNm = brofcNm;
	}

	/**
	 * @return the chekPerfmCnfmerDeptNm
	 */
	public String getChekPerfmCnfmerDeptNm() {
		return chekPerfmCnfmerDeptNm;
	}

	/**
	 * @param chekPerfmCnfmerDeptNm the chekPerfmCnfmerDeptNm to set
	 */
	public void setChekPerfmCnfmerDeptNm(String chekPerfmCnfmerDeptNm) {
		this.chekPerfmCnfmerDeptNm = chekPerfmCnfmerDeptNm;
	}

	/**
	 * @return the chekPerfmCnfmerPositNm
	 */
	public String getChekPerfmCnfmerPositNm() {
		return chekPerfmCnfmerPositNm;
	}

	/**
	 * @param chekPerfmCnfmerPositNm the chekPerfmCnfmerPositNm to set
	 */
	public void setChekPerfmCnfmerPositNm(String chekPerfmCnfmerPositNm) {
		this.chekPerfmCnfmerPositNm = chekPerfmCnfmerPositNm;
	}

	/**
	 * @return the chekPerfmCnfmerNm
	 */
	public String getChekPerfmCnfmerNm() {
		return chekPerfmCnfmerNm;
	}

	/**
	 * @param chekPerfmCnfmerNm the chekPerfmCnfmerNm to set
	 */
	public void setChekPerfmCnfmerNm(String chekPerfmCnfmerNm) {
		this.chekPerfmCnfmerNm = chekPerfmCnfmerNm;
	}

	/**
	 * @return the chekPointDesc
	 */
	public String getChekPointDesc() {
		return chekPointDesc;
	}

	/**
	 * @param chekPointDesc the chekPointDesc to set
	 */
	public void setChekPointDesc(String chekPointDesc) {
		this.chekPointDesc = chekPointDesc;
	}

	/**
	 * @return the chekImproDesc
	 */
	public String getChekImproDesc() {
		return chekImproDesc;
	}

	/**
	 * @param chekImproDesc the chekImproDesc to set
	 */
	public void setChekImproDesc(String chekImproDesc) {
		this.chekImproDesc = chekImproDesc;
	}

	/**
	 * @return the chekProgsStepCd
	 */
	public String getChekProgsStepCd() {
		return chekProgsStepCd;
	}

	/**
	 * @param chekProgsStepCd the chekProgsStepCd to set
	 */
	public void setChekProgsStepCd(String chekProgsStepCd) {
		this.chekProgsStepCd = chekProgsStepCd;
	}

	/**
	 * @return the chekProgsStatCd
	 */
	public String getChekProgsStatCd() {
		return chekProgsStatCd;
	}

	/**
	 * @param chekProgsStatCd the chekProgsStatCd to set
	 */
	public void setChekProgsStatCd(String chekProgsStatCd) {
		this.chekProgsStatCd = chekProgsStatCd;
	}

	/**
	 * @return the chekResultRegYn
	 */
	public String getChekResultRegYn() {
		return chekResultRegYn;
	}

	/**
	 * @param chekResultRegYn the chekResultRegYn to set
	 */
	public void setChekResultRegYn(String chekResultRegYn) {
		this.chekResultRegYn = chekResultRegYn;
	}

	/**
	 * @return the chekPerfmCfmDt
	 */
	public String getChekPerfmCfmDt() {
		return chekPerfmCfmDt;
	}

	/**
	 * @param chekPerfmCfmDt the chekPerfmCfmDt to set
	 */
	public void setChekPerfmCfmDt(String chekPerfmCfmDt) {
		this.chekPerfmCfmDt = chekPerfmCfmDt;
	}

	/**
	 * @return the chekPerfmCfmerId
	 */
	public String getChekPerfmCfmerId() {
		return chekPerfmCfmerId;
	}

	/**
	 * @param chekPerfmCfmerId the chekPerfmCfmerId to set
	 */
	public void setChekPerfmCfmerId(String chekPerfmCfmerId) {
		this.chekPerfmCfmerId = chekPerfmCfmerId;
	}

	/**
	 * @return the chekPerfmCfmerNm
	 */
	public String getChekPerfmCfmerNm() {
		return chekPerfmCfmerNm;
	}

	/**
	 * @param chekPerfmCfmerNm the chekPerfmCfmerNm to set
	 */
	public void setChekPerfmCfmerNm(String chekPerfmCfmerNm) {
		this.chekPerfmCfmerNm = chekPerfmCfmerNm;
	}

	/**
	 * @return the limsId
	 */
	public String getLimsId() {
		return limsId;
	}

	/**
	 * @param limsId the limsId to set
	 */
	public void setLimsId(String limsId) {
		this.limsId = limsId;
	}

	/**
	 * @return the limsNm
	 */
	public String getLimsNm() {
		return limsNm;
	}

	/**
	 * @param limsNm the limsNm to set
	 */
	public void setLimsNm(String limsNm) {
		this.limsNm = limsNm;
	}

	/**
	 * @return the crterId
	 */
	public String getCrterId() {
		return crterId;
	}

	/**
	 * @param crterId the crterId to set
	 */
	public void setCrterId(String crterId) {
		this.crterId = crterId;
	}

	/**
	 * @return the subject
	 */
	public String getSubject() {
		return subject;
	}

	/**
	 * @param subject the subject to set
	 */
	public void setSubject(String subject) {
		this.subject = subject;
	}

	/**
	 * @return the banKnd
	 */
	public String getBanKnd() {
		return banKnd;
	}

	/**
	 * @param banKnd the banKnd to set
	 */
	public void setBanKnd(String banKnd) {
		this.banKnd = banKnd;
	}

	/**
	 * @return the banKndNm
	 */
	public String getBanKndNm() {
		return banKndNm;
	}

	/**
	 * @param banKndNm the banKndNm to set
	 */
	public void setBanKndNm(String banKndNm) {
		this.banKndNm = banKndNm;
	}


	/**
	 * @return the roleNo
	 */
	public String getRoleNo() {
		return roleNo;
	}


	/**
	 * @param roleNo the roleNo to set
	 */
	public void setRoleNo(String roleNo) {
		this.roleNo = roleNo;
	}

    public String getChekEvalFgDtlNm() {
        return chekEvalFgDtlNm;
    }

    public void setChekEvalFgDtlNm(String chekEvalFgDtlNm) {
        this.chekEvalFgDtlNm = chekEvalFgDtlNm;
    }
}
