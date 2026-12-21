package iit.hdLims.rs.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Rs10VO {
	private String rfsdGrup1Cd, rfsdGrup1Nm, chngId, chngNm, chngDate;

	private String rfsdGrup2Cd, rfsdGrup2Nm;

	private String rfsdIdx, shlfeDt, dsusDt, mtlrCd;

	private String rfsdChckIdx, subject, chckDt, chckRst, chckId;
	private String fileId, state, skilId, skilNm, substId, substNm, skilCnfmDate;

	//기타
	private String prdtCode, prdtname, mtlrClCd, mtlrClNm, makr, chckDt1, chckDt2;

	private List<Rs10SubVO> addLst;
	private List<Rs10SubVO> uptLst;
	private List<Rs10VO> addRfsdLst;

	//confirm
	private String searchType, userId;
	/**
	 * @return the searchType
	 */
	public String getSearchType() {
		return searchType;
	}
	/**
	 * @param searchType the searchType to set
	 */
	public void setSearchType(String searchType) {
		this.searchType = searchType;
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
	 * @return the chckDt1
	 */
	public String getChckDt1() {
		return chckDt1;
	}
	/**
	 * @param chckDt1 the chckDt1 to set
	 */
	public void setChckDt1(String chckDt1) {
		this.chckDt1 = chckDt1;
	}
	/**
	 * @return the chckDt2
	 */
	public String getChckDt2() {
		return chckDt2;
	}
	/**
	 * @param chckDt2 the chckDt2 to set
	 */
	public void setChckDt2(String chckDt2) {
		this.chckDt2 = chckDt2;
	}
	/**
	 * @return the chckId
	 */
	public String getChckId() {
		return chckId;
	}
	/**
	 * @param chckId the chckId to set
	 */
	public void setChckId(String chckId) {
		this.chckId = chckId;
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
	 * @return the makr
	 */
	public String getMakr() {
		return makr;
	}
	/**
	 * @param makr the makr to set
	 */
	public void setMakr(String makr) {
		this.makr = makr;
	}
	/**
	 * @return the addRfsdLst
	 */
	public List<Rs10VO> getAddRfsdLst() {
		return addRfsdLst;
	}
	/**
	 * @param addRfsdLst the addRfsdLst to set
	 */
	public void setAddRfsdLst(List<Rs10VO> addRfsdLst) {
		this.addRfsdLst = addRfsdLst;
	}
	/**
	 * @return the prdtCode
	 */
	public String getPrdtCode() {
		return prdtCode;
	}
	/**
	 * @param prdtCode the prdtCode to set
	 */
	public void setPrdtCode(String prdtCode) {
		this.prdtCode = prdtCode;
	}
	/**
	 * @return the prdtname
	 */
	public String getPrdtname() {
		return prdtname;
	}
	/**
	 * @param prdtname the prdtname to set
	 */
	public void setPrdtname(String prdtname) {
		this.prdtname = prdtname;
	}
	/**
	 * @return the mtlrClCd
	 */
	public String getMtlrClCd() {
		return mtlrClCd;
	}
	/**
	 * @param mtlrClCd the mtlrClCd to set
	 */
	public void setMtlrClCd(String mtlrClCd) {
		this.mtlrClCd = mtlrClCd;
	}
	/**
	 * @return the mtlrClNm
	 */
	public String getMtlrClNm() {
		return mtlrClNm;
	}
	/**
	 * @param mtlrClNm the mtlrClNm to set
	 */
	public void setMtlrClNm(String mtlrClNm) {
		this.mtlrClNm = mtlrClNm;
	}
	/**
	 * @return the rfsdGrup1Cd
	 */
	public String getRfsdGrup1Cd() {
		return rfsdGrup1Cd;
	}
	/**
	 * @param rfsdGrup1Cd the rfsdGrup1Cd to set
	 */
	public void setRfsdGrup1Cd(String rfsdGrup1Cd) {
		this.rfsdGrup1Cd = rfsdGrup1Cd;
	}
	/**
	 * @return the rfsdGrup1Nm
	 */
	public String getRfsdGrup1Nm() {
		return rfsdGrup1Nm;
	}
	/**
	 * @param rfsdGrup1Nm the rfsdGrup1Nm to set
	 */
	public void setRfsdGrup1Nm(String rfsdGrup1Nm) {
		this.rfsdGrup1Nm = rfsdGrup1Nm;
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
	 * @return the rfsdGrup2Cd
	 */
	public String getRfsdGrup2Cd() {
		return rfsdGrup2Cd;
	}
	/**
	 * @param rfsdGrup2Cd the rfsdGrup2Cd to set
	 */
	public void setRfsdGrup2Cd(String rfsdGrup2Cd) {
		this.rfsdGrup2Cd = rfsdGrup2Cd;
	}
	/**
	 * @return the rfsdGrup2Nm
	 */
	public String getRfsdGrup2Nm() {
		return rfsdGrup2Nm;
	}
	/**
	 * @param rfsdGrup2Nm the rfsdGrup2Nm to set
	 */
	public void setRfsdGrup2Nm(String rfsdGrup2Nm) {
		this.rfsdGrup2Nm = rfsdGrup2Nm;
	}
	/**
	 * @return the rfsdIdx
	 */
	public String getRfsdIdx() {
		return rfsdIdx;
	}
	/**
	 * @param rfsdIdx the rfsdIdx to set
	 */
	public void setRfsdIdx(String rfsdIdx) {
		this.rfsdIdx = rfsdIdx;
	}
	/**
	 * @return the shlfeDt
	 */
	public String getShlfeDt() {
		return shlfeDt;
	}
	/**
	 * @param shlfeDt the shlfeDt to set
	 */
	public void setShlfeDt(String shlfeDt) {
		this.shlfeDt = shlfeDt;
	}
	/**
	 * @return the dsusDt
	 */
	public String getDsusDt() {
		return dsusDt;
	}
	/**
	 * @param dsusDt the dsusDt to set
	 */
	public void setDsusDt(String dsusDt) {
		this.dsusDt = dsusDt;
	}
	/**
	 * @return the mtlrCd
	 */
	public String getMtlrCd() {
		return mtlrCd;
	}
	/**
	 * @param mtlrCd the mtlrCd to set
	 */
	public void setMtlrCd(String mtlrCd) {
		this.mtlrCd = mtlrCd;
	}
	/**
	 * @return the rfsdChckIdx
	 */
	public String getRfsdChckIdx() {
		return rfsdChckIdx;
	}
	/**
	 * @param rfsdChckIdx the rfsdChckIdx to set
	 */
	public void setRfsdChckIdx(String rfsdChckIdx) {
		this.rfsdChckIdx = rfsdChckIdx;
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
	 * @return the chckDt
	 */
	public String getChckDt() {
		return chckDt;
	}
	/**
	 * @param chckDt the chckDt to set
	 */
	public void setChckDt(String chckDt) {
		this.chckDt = chckDt;
	}
	/**
	 * @return the chckRst
	 */
	public String getChckRst() {
		return chckRst;
	}
	/**
	 * @param chckRst the chckRst to set
	 */
	public void setChckRst(String chckRst) {
		this.chckRst = chckRst;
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
	 * @return the state
	 */
	public String getState() {
		return state;
	}
	/**
	 * @param state the state to set
	 */
	public void setState(String state) {
		this.state = state;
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
	 * @return the skilNm
	 */
	public String getSkilNm() {
		return skilNm;
	}
	/**
	 * @param skilNm the skilNm to set
	 */
	public void setSkilNm(String skilNm) {
		this.skilNm = skilNm;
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
	 * @return the skilCnfmDate
	 */
	public String getSkilCnfmDate() {
		return skilCnfmDate;
	}
	/**
	 * @param skilCnfmDate the skilCnfmDate to set
	 */
	public void setSkilCnfmDate(String skilCnfmDate) {
		this.skilCnfmDate = skilCnfmDate;
	}
	/**
	 * @return the addLst
	 */
	public List<Rs10SubVO> getAddLst() {
		return addLst;
	}
	/**
	 * @param addLst the addLst to set
	 */
	public void setAddLst(List<Rs10SubVO> addLst) {
		this.addLst = addLst;
	}
	/**
	 * @return the uptLst
	 */
	public List<Rs10SubVO> getUptLst() {
		return uptLst;
	}
	/**
	 * @param uptLst the uptLst to set
	 */
	public void setUptLst(List<Rs10SubVO> uptLst) {
		this.uptLst = uptLst;
	}
}
