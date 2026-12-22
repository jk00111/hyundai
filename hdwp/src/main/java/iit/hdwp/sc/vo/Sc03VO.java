package iit.hdwp.sc.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sc03VO extends CommonVO{
	private String acitMsrIdx, brofc, diaryChckDt, diaryChckId;
	private String brofcNm, diaryChckNm, jdgNm, brandTeamNm;

	//dtl
	private String brandMstCd, specVal, resultVal, jdgSe, chtm, acitDesc;

	private String brandNm;

	//날짜 search
	private String searchDate1, searchDate2;

	private String saveType, labSeYn;

	private String banKnd, banKndNm;

	//추가
	private List<Sc03VO> addGridList;
	private List<Sc03VO> updateGridList;
	private List<Sc03VO> delGridList;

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
	 * @return the addGridList
	 */
	public List<Sc03VO> getAddGridList() {
		return addGridList;
	}

	/**
	 * @param addGridList the addGridList to set
	 */
	public void setAddGridList(List<Sc03VO> addGridList) {
		this.addGridList = addGridList;
	}

	/**
	 * @return the updateGridList
	 */
	public List<Sc03VO> getUpdateGridList() {
		return updateGridList;
	}

	/**
	 * @param updateGridList the updateGridList to set
	 */
	public void setUpdateGridList(List<Sc03VO> updateGridList) {
		this.updateGridList = updateGridList;
	}

	/**
	 * @return the delGridList
	 */
	public List<Sc03VO> getDelGridList() {
		return delGridList;
	}

	/**
	 * @param delGridList the delGridList to set
	 */
	public void setDelGridList(List<Sc03VO> delGridList) {
		this.delGridList = delGridList;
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

	/**
	 * @return the jdgNm
	 */
	public String getJdgNm() {
		return jdgNm;
	}

	/**
	 * @param jdgNm the jdgNm to set
	 */
	public void setJdgNm(String jdgNm) {
		this.jdgNm = jdgNm;
	}

	/**
	 * @return the diaryChckNm
	 */
	public String getDiaryChckNm() {
		return diaryChckNm;
	}

	/**
	 * @param diaryChckNm the diaryChckNm to set
	 */
	public void setDiaryChckNm(String diaryChckNm) {
		this.diaryChckNm = diaryChckNm;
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
	 * @return the searchDate1
	 */
	public String getSearchDate1() {
		return searchDate1;
	}

	/**
	 * @param searchDate1 the searchDate1 to set
	 */
	public void setSearchDate1(String searchDate1) {
		this.searchDate1 = searchDate1;
	}

	/**
	 * @return the searchDate2
	 */
	public String getSearchDate2() {
		return searchDate2;
	}

	/**
	 * @param searchDate2 the searchDate2 to set
	 */
	public void setSearchDate2(String searchDate2) {
		this.searchDate2 = searchDate2;
	}

	/**
	 * @return the acitMsrIdx
	 */
	public String getAcitMsrIdx() {
		return acitMsrIdx;
	}

	/**
	 * @param acitMsrIdx the acitMsrIdx to set
	 */
	public void setAcitMsrIdx(String acitMsrIdx) {
		this.acitMsrIdx = acitMsrIdx;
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
	 * @return the diaryChckDt
	 */
	public String getDiaryChckDt() {
		return diaryChckDt;
	}

	/**
	 * @param diaryChckDt the diaryChckDt to set
	 */
	public void setDiaryChckDt(String diaryChckDt) {
		this.diaryChckDt = diaryChckDt;
	}

	/**
	 * @return the diaryChckId
	 */
	public String getDiaryChckId() {
		return diaryChckId;
	}

	/**
	 * @param diaryChckId the diaryChckId to set
	 */
	public void setDiaryChckId(String diaryChckId) {
		this.diaryChckId = diaryChckId;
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
	 * @return the resultVal
	 */
	public String getResultVal() {
		return resultVal;
	}

	/**
	 * @param resultVal the resultVal to set
	 */
	public void setResultVal(String resultVal) {
		this.resultVal = resultVal;
	}

	/**
	 * @return the jdgSe
	 */
	public String getJdgSe() {
		return jdgSe;
	}

	/**
	 * @param jdgSe the jdgSe to set
	 */
	public void setJdgSe(String jdgSe) {
		this.jdgSe = jdgSe;
	}

	/**
	 * @return the chtm
	 */
	public String getChtm() {
		return chtm;
	}

	/**
	 * @param chtm the chtm to set
	 */
	public void setChtm(String chtm) {
		this.chtm = chtm;
	}

	/**
	 * @return the acitDesc
	 */
	public String getAcitDesc() {
		return acitDesc;
	}

	/**
	 * @param acitDesc the acitDesc to set
	 */
	public void setAcitDesc(String acitDesc) {
		this.acitDesc = acitDesc;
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
}
