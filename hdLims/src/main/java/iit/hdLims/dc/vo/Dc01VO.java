package iit.hdLims.dc.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Dc01VO {
	//문서관리
	private String docIdx, docSe, docNm, docNo, chngId, chngNm, chngDate;
	//문서이력
	private String docHisSeq, hisSe, enfmDt, enreDt, reas, fileId;
	private String userId, userNm, chngDt1, chngDt2, saveType, num;

	//저장리스트
	private List<Dc01VO> addGridLst;
	private List<Dc01VO> updateGridData03	;

	//결재
	private String apprId,tkawyState,apprUserId,rsfcNm,index,substId,substNm,rtnReas,prosState,prosState2;
	private String createId,outYn,apprNo,apprSeq,apprName,useYn,apprDt,userCd, rsfcSeq, rsfcCd;
	private String code, codeName;

	private List<Dc01VO> gridData 	;
	private String managerNm;

	/**
	 * @return the managerNm
	 */
	public String getManagerNm() {
		return managerNm;
	}
	/**
	 * @param managerNm the managerNm to set
	 */
	public void setManagerNm(String managerNm) {
		this.managerNm = managerNm;
	}
	/**
	 * @return the substNm
	 */
	public String getSubstNm() {
		return substNm;
	}
	/**
	 * @param substNm the substNm to set
	 */
	public void setSubstNm(String substNm) {
		this.substNm = substNm;
	}
	/**
	 * @return the updateGridData03
	 */
	public List<Dc01VO> getUpdateGridData03() {
		return updateGridData03;
	}
	/**
	 * @param updateGridData03 the updateGridData03 to set
	 */
	public void setUpdateGridData03(List<Dc01VO> updateGridData03) {
		this.updateGridData03 = updateGridData03;
	}
	/**
	 * @return the code
	 */
	public String getCode() {
		return code;
	}
	/**
	 * @param code the code to set
	 */
	public void setCode(String code) {
		this.code = code;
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
	 * @return the userCd
	 */
	public String getUserCd() {
		return userCd;
	}
	/**
	 * @param userCd the userCd to set
	 */
	public void setUserCd(String userCd) {
		this.userCd = userCd;
	}
	/**
	 * @return the rsfcSeq
	 */
	public String getRsfcSeq() {
		return rsfcSeq;
	}
	/**
	 * @param rsfcSeq the rsfcSeq to set
	 */
	public void setRsfcSeq(String rsfcSeq) {
		this.rsfcSeq = rsfcSeq;
	}
	/**
	 * @return the rsfcCd
	 */
	public String getRsfcCd() {
		return rsfcCd;
	}
	/**
	 * @param rsfcCd the rsfcCd to set
	 */
	public void setRsfcCd(String rsfcCd) {
		this.rsfcCd = rsfcCd;
	}
	/**
	 * @return the apprDt
	 */
	public String getApprDt() {
		return apprDt;
	}
	/**
	 * @param apprDt the apprDt to set
	 */
	public void setApprDt(String apprDt) {
		this.apprDt = apprDt;
	}
	/**
	 * @return the gridData
	 */
	public List<Dc01VO> getGridData() {
		return gridData;
	}
	/**
	 * @param gridData the gridData to set
	 */
	public void setGridData(List<Dc01VO> gridData) {
		this.gridData = gridData;
	}
	/**
	 * @return the useYn
	 */
	public String getUseYn() {
		return useYn;
	}
	/**
	 * @param useYn the useYn to set
	 */
	public void setUseYn(String useYn) {
		this.useYn = useYn;
	}
	/**
	 * @return the substId
	 */
	public String getSubstId() {
		return substId;
	}
	/**
	 * @param substId the substId to set
	 */
	public void setSubstId(String substId) {
		this.substId = substId;
	}
	/**
	 * @return the rtnReas
	 */
	public String getRtnReas() {
		return rtnReas;
	}
	/**
	 * @param rtnReas the rtnReas to set
	 */
	public void setRtnReas(String rtnReas) {
		this.rtnReas = rtnReas;
	}
	/**
	 * @return the prosState
	 */
	public String getProsState() {
		return prosState;
	}
	/**
	 * @param prosState the prosState to set
	 */
	public void setProsState(String prosState) {
		this.prosState = prosState;
	}
	/**
	 * @return the prosState2
	 */
	public String getProsState2() {
		return prosState2;
	}
	/**
	 * @param prosState2 the prosState2 to set
	 */
	public void setProsState2(String prosState2) {
		this.prosState2 = prosState2;
	}
	/**
	 * @return the createId
	 */
	public String getCreateId() {
		return createId;
	}
	/**
	 * @param createId the createId to set
	 */
	public void setCreateId(String createId) {
		this.createId = createId;
	}
	/**
	 * @return the outYn
	 */
	public String getOutYn() {
		return outYn;
	}
	/**
	 * @param outYn the outYn to set
	 */
	public void setOutYn(String outYn) {
		this.outYn = outYn;
	}
	/**
	 * @return the apprNo
	 */
	public String getApprNo() {
		return apprNo;
	}
	/**
	 * @param apprNo the apprNo to set
	 */
	public void setApprNo(String apprNo) {
		this.apprNo = apprNo;
	}
	/**
	 * @return the apprSeq
	 */
	public String getApprSeq() {
		return apprSeq;
	}
	/**
	 * @param apprSeq the apprSeq to set
	 */
	public void setApprSeq(String apprSeq) {
		this.apprSeq = apprSeq;
	}
	/**
	 * @return the apprName
	 */
	public String getApprName() {
		return apprName;
	}
	/**
	 * @param apprName the apprName to set
	 */
	public void setApprName(String apprName) {
		this.apprName = apprName;
	}
	/**
	 * @return the apprId
	 */
	public String getApprId() {
		return apprId;
	}
	/**
	 * @param apprId the apprId to set
	 */
	public void setApprId(String apprId) {
		this.apprId = apprId;
	}
	/**
	 * @return the tkawyState
	 */
	public String getTkawyState() {
		return tkawyState;
	}
	/**
	 * @param tkawyState the tkawyState to set
	 */
	public void setTkawyState(String tkawyState) {
		this.tkawyState = tkawyState;
	}
	/**
	 * @return the apprUserId
	 */
	public String getApprUserId() {
		return apprUserId;
	}
	/**
	 * @param apprUserId the apprUserId to set
	 */
	public void setApprUserId(String apprUserId) {
		this.apprUserId = apprUserId;
	}
	/**
	 * @return the rsfcNm
	 */
	public String getRsfcNm() {
		return rsfcNm;
	}
	/**
	 * @param rsfcNm the rsfcNm to set
	 */
	public void setRsfcNm(String rsfcNm) {
		this.rsfcNm = rsfcNm;
	}
	/**
	 * @return the index
	 */
	public String getIndex() {
		return index;
	}
	/**
	 * @param index the index to set
	 */
	public void setIndex(String index) {
		this.index = index;
	}
	/**
	 * @return the num
	 */
	public String getNum() {
		return num;
	}
	/**
	 * @param num the num to set
	 */
	public void setNum(String num) {
		this.num = num;
	}
	private List<Dc01VO> uptGridLst;
	private List<Dc01VO> delGridLst;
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
	 * @return the addGridLst
	 */
	public List<Dc01VO> getAddGridLst() {
		return addGridLst;
	}
	/**
	 * @param addGridLst the addGridLst to set
	 */
	public void setAddGridLst(List<Dc01VO> addGridLst) {
		this.addGridLst = addGridLst;
	}
	/**
	 * @return the uptGridLst
	 */
	public List<Dc01VO> getUptGridLst() {
		return uptGridLst;
	}
	/**
	 * @param uptGridLst the uptGridLst to set
	 */
	public void setUptGridLst(List<Dc01VO> uptGridLst) {
		this.uptGridLst = uptGridLst;
	}
	/**
	 * @return the delGridLst
	 */
	public List<Dc01VO> getDelGridLst() {
		return delGridLst;
	}
	/**
	 * @param delGridLst the delGridLst to set
	 */
	public void setDelGridLst(List<Dc01VO> delGridLst) {
		this.delGridLst = delGridLst;
	}
	/**
	 * @return the chngDt1
	 */
	public String getChngDt1() {
		return chngDt1;
	}
	/**
	 * @param chngDt1 the chngDt1 to set
	 */
	public void setChngDt1(String chngDt1) {
		this.chngDt1 = chngDt1;
	}
	/**
	 * @return the chngDt2
	 */
	public String getChngDt2() {
		return chngDt2;
	}
	/**
	 * @param chngDt2 the chngDt2 to set
	 */
	public void setChngDt2(String chngDt2) {
		this.chngDt2 = chngDt2;
	}
	/**
	 * @return the chngNm
	 */
	public String getChngNm() {
		return chngNm;
	}
	/**
	 * @param chngNm the chngNm to set
	 */
	public void setChngNm(String chngNm) {
		this.chngNm = chngNm;
	}
	/**
	 * @return the userId
	 */
	public String getUserId() {
		return userId;
	}
	/**
	 * @param userId the userId to set
	 */
	public void setUserId(String userId) {
		this.userId = userId;
	}
	/**
	 * @return the userNm
	 */
	public String getUserNm() {
		return userNm;
	}
	/**
	 * @param userNm the userNm to set
	 */
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	/**
	 * @return the docIdx
	 */
	public String getDocIdx() {
		return docIdx;
	}
	/**
	 * @param docIdx the docIdx to set
	 */
	public void setDocIdx(String docIdx) {
		this.docIdx = docIdx;
	}
	/**
	 * @return the docSe
	 */
	public String getDocSe() {
		return docSe;
	}
	/**
	 * @param docSe the docSe to set
	 */
	public void setDocSe(String docSe) {
		this.docSe = docSe;
	}
	/**
	 * @return the docNm
	 */
	public String getDocNm() {
		return docNm;
	}
	/**
	 * @param docNm the docNm to set
	 */
	public void setDocNm(String docNm) {
		this.docNm = docNm;
	}
	/**
	 * @return the docNo
	 */
	public String getDocNo() {
		return docNo;
	}
	/**
	 * @param docNo the docNo to set
	 */
	public void setDocNo(String docNo) {
		this.docNo = docNo;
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
	 * @return the docHisSeq
	 */
	public String getDocHisSeq() {
		return docHisSeq;
	}
	/**
	 * @param docHisSeq the docHisSeq to set
	 */
	public void setDocHisSeq(String docHisSeq) {
		this.docHisSeq = docHisSeq;
	}
	/**
	 * @return the hisSe
	 */
	public String getHisSe() {
		return hisSe;
	}
	/**
	 * @param hisSe the hisSe to set
	 */
	public void setHisSe(String hisSe) {
		this.hisSe = hisSe;
	}
	/**
	 * @return the enfmDt
	 */
	public String getEnfmDt() {
		return enfmDt;
	}
	/**
	 * @param enfmDt the enfmDt to set
	 */
	public void setEnfmDt(String enfmDt) {
		this.enfmDt = enfmDt;
	}
	/**
	 * @return the enreDt
	 */
	public String getEnreDt() {
		return enreDt;
	}
	/**
	 * @param enreDt the enreDt to set
	 */
	public void setEnreDt(String enreDt) {
		this.enreDt = enreDt;
	}
	/**
	 * @return the reas
	 */
	public String getReas() {
		return reas;
	}
	/**
	 * @param reas the reas to set
	 */
	public void setReas(String reas) {
		this.reas = reas;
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
}
