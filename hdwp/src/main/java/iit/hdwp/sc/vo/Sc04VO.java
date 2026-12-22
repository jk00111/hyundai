package iit.hdwp.sc.vo;

import iit.hdwp.cm.vo.CommonVO;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sc04VO extends CommonVO{
	private String tprtMsrIdx, brofc, diaryChckDt, diaryChckId, diaryChckNm;
	private String brandMstCd, jdgSe, jgdNm, brandNm;
	private String rfgaMinSpec, rfgaMaxSpec, frezMinSpec, frezMaxSpec;
	private String rfga01, rfga02, rfga03, rfga04, rfga05, rfga06, rfga07, rfga08, rfga09, rfga10;
	private String frez01, frez02, frez03, frez04, frez05, frez06, frez07, frez08, frez09, frez10;
	private String etc;

	private String saveType, labSeYn, searchDate1, searchDate2;
	private String banKnd, banKndNm;

	//추가, 삭제, 수정
	private List<Sc04VO> addGridList;
	private List<Sc04VO> updateGridList;
	private List<Sc04VO> delGridList;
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
	 * @return the tprtMsrIdx
	 */
	public String getTprtMsrIdx() {
		return tprtMsrIdx;
	}
	/**
	 * @param tprtMsrIdx the tprtMsrIdx to set
	 */
	public void setTprtMsrIdx(String tprtMsrIdx) {
		this.tprtMsrIdx = tprtMsrIdx;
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
	 * @return the jgdNm
	 */
	public String getJgdNm() {
		return jgdNm;
	}
	/**
	 * @param jgdNm the jgdNm to set
	 */
	public void setJgdNm(String jgdNm) {
		this.jgdNm = jgdNm;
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
	 * @return the rfgaMinSpec
	 */
	public String getRfgaMinSpec() {
		return rfgaMinSpec;
	}
	/**
	 * @param rfgaMinSpec the rfgaMinSpec to set
	 */
	public void setRfgaMinSpec(String rfgaMinSpec) {
		this.rfgaMinSpec = rfgaMinSpec;
	}
	/**
	 * @return the rfgaMaxSpec
	 */
	public String getRfgaMaxSpec() {
		return rfgaMaxSpec;
	}
	/**
	 * @param rfgaMaxSpec the rfgaMaxSpec to set
	 */
	public void setRfgaMaxSpec(String rfgaMaxSpec) {
		this.rfgaMaxSpec = rfgaMaxSpec;
	}
	/**
	 * @return the frezMinSpec
	 */
	public String getFrezMinSpec() {
		return frezMinSpec;
	}
	/**
	 * @param frezMinSpec the frezMinSpec to set
	 */
	public void setFrezMinSpec(String frezMinSpec) {
		this.frezMinSpec = frezMinSpec;
	}
	/**
	 * @return the frezMaxSpec
	 */
	public String getFrezMaxSpec() {
		return frezMaxSpec;
	}
	/**
	 * @param frezMaxSpec the frezMaxSpec to set
	 */
	public void setFrezMaxSpec(String frezMaxSpec) {
		this.frezMaxSpec = frezMaxSpec;
	}
	/**
	 * @return the rfga01
	 */
	public String getRfga01() {
		return rfga01;
	}
	/**
	 * @param rfga01 the rfga01 to set
	 */
	public void setRfga01(String rfga01) {
		this.rfga01 = rfga01;
	}
	/**
	 * @return the rfga02
	 */
	public String getRfga02() {
		return rfga02;
	}
	/**
	 * @param rfga02 the rfga02 to set
	 */
	public void setRfga02(String rfga02) {
		this.rfga02 = rfga02;
	}
	/**
	 * @return the rfga03
	 */
	public String getRfga03() {
		return rfga03;
	}
	/**
	 * @param rfga03 the rfga03 to set
	 */
	public void setRfga03(String rfga03) {
		this.rfga03 = rfga03;
	}
	/**
	 * @return the rfga04
	 */
	public String getRfga04() {
		return rfga04;
	}
	/**
	 * @param rfga04 the rfga04 to set
	 */
	public void setRfga04(String rfga04) {
		this.rfga04 = rfga04;
	}
	/**
	 * @return the rfga05
	 */
	public String getRfga05() {
		return rfga05;
	}
	/**
	 * @param rfga05 the rfga05 to set
	 */
	public void setRfga05(String rfga05) {
		this.rfga05 = rfga05;
	}
	/**
	 * @return the frez01
	 */
	public String getFrez01() {
		return frez01;
	}
	/**
	 * @param frez01 the frez01 to set
	 */
	public void setFrez01(String frez01) {
		this.frez01 = frez01;
	}
	/**
	 * @return the frez02
	 */
	public String getFrez02() {
		return frez02;
	}
	/**
	 * @param frez02 the frez02 to set
	 */
	public void setFrez02(String frez02) {
		this.frez02 = frez02;
	}
	/**
	 * @return the frez03
	 */
	public String getFrez03() {
		return frez03;
	}
	/**
	 * @param frez03 the frez03 to set
	 */
	public void setFrez03(String frez03) {
		this.frez03 = frez03;
	}
	/**
	 * @return the frez04
	 */
	public String getFrez04() {
		return frez04;
	}
	/**
	 * @param frez04 the frez04 to set
	 */
	public void setFrez04(String frez04) {
		this.frez04 = frez04;
	}
	/**
	 * @return the frez05
	 */
	public String getFrez05() {
		return frez05;
	}
	/**
	 * @param frez05 the frez05 to set
	 */
	public void setFrez05(String frez05) {
		this.frez05 = frez05;
	}
	/**
	 * @return the addGridList
	 */
	public List<Sc04VO> getAddGridList() {
		return addGridList;
	}
	/**
	 * @param addGridList the addGridList to set
	 */
	public void setAddGridList(List<Sc04VO> addGridList) {
		this.addGridList = addGridList;
	}
	/**
	 * @return the updateGridList
	 */
	public List<Sc04VO> getUpdateGridList() {
		return updateGridList;
	}
	/**
	 * @param updateGridList the updateGridList to set
	 */
	public void setUpdateGridList(List<Sc04VO> updateGridList) {
		this.updateGridList = updateGridList;
	}
	/**
	 * @return the delGridList
	 */
	public List<Sc04VO> getDelGridList() {
		return delGridList;
	}
	/**
	 * @param delGridList the delGridList to set
	 */
	public void setDelGridList(List<Sc04VO> delGridList) {
		this.delGridList = delGridList;
	}
	/**
	 * @return the rfga06
	 */
	public String getRfga06() {
		return rfga06;
	}
	/**
	 * @param rfga06 the rfga06 to set
	 */
	public void setRfga06(String rfga06) {
		this.rfga06 = rfga06;
	}
	/**
	 * @return the rfga07
	 */
	public String getRfga07() {
		return rfga07;
	}
	/**
	 * @param rfga07 the rfga07 to set
	 */
	public void setRfga07(String rfga07) {
		this.rfga07 = rfga07;
	}
	/**
	 * @return the rfga08
	 */
	public String getRfga08() {
		return rfga08;
	}
	/**
	 * @param rfga08 the rfga08 to set
	 */
	public void setRfga08(String rfga08) {
		this.rfga08 = rfga08;
	}
	/**
	 * @return the rfga09
	 */
	public String getRfga09() {
		return rfga09;
	}
	/**
	 * @param rfga09 the rfga09 to set
	 */
	public void setRfga09(String rfga09) {
		this.rfga09 = rfga09;
	}
	/**
	 * @return the rfga10
	 */
	public String getRfga10() {
		return rfga10;
	}
	/**
	 * @param rfga10 the rfga10 to set
	 */
	public void setRfga10(String rfga10) {
		this.rfga10 = rfga10;
	}
	/**
	 * @return the frez06
	 */
	public String getFrez06() {
		return frez06;
	}
	/**
	 * @param frez06 the frez06 to set
	 */
	public void setFrez06(String frez06) {
		this.frez06 = frez06;
	}
	/**
	 * @return the frez07
	 */
	public String getFrez07() {
		return frez07;
	}
	/**
	 * @param frez07 the frez07 to set
	 */
	public void setFrez07(String frez07) {
		this.frez07 = frez07;
	}
	/**
	 * @return the frez08
	 */
	public String getFrez08() {
		return frez08;
	}
	/**
	 * @param frez08 the frez08 to set
	 */
	public void setFrez08(String frez08) {
		this.frez08 = frez08;
	}
	/**
	 * @return the frez09
	 */
	public String getFrez09() {
		return frez09;
	}
	/**
	 * @param frez09 the frez09 to set
	 */
	public void setFrez09(String frez09) {
		this.frez09 = frez09;
	}
	/**
	 * @return the frez10
	 */
	public String getFrez10() {
		return frez10;
	}
	/**
	 * @param frez10 the frez10 to set
	 */
	public void setFrez10(String frez10) {
		this.frez10 = frez10;
	}
	/**
	 * @return the etc
	 */
	public String getEtc() {
		return etc;
	}
	/**
	 * @param etc the etc to set
	 */
	public void setEtc(String etc) {
		this.etc = etc;
	}

}
