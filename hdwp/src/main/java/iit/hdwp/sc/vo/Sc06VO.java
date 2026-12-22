package iit.hdwp.sc.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sc06VO {

	private String teamSe, kndSe, mrrqltSe, specVal, mimmValSe;
	private String useYn;

	//추가
	private List<Sc06VO> addGridList;
	private List<Sc06VO> updateGridList;
	private List<Sc06VO> delGridList;
	/**
	 * @return the addGridList
	 */
	public List<Sc06VO> getAddGridList() {
		return addGridList;
	}
	/**
	 * @param addGridList the addGridList to set
	 */
	public void setAddGridList(List<Sc06VO> addGridList) {
		this.addGridList = addGridList;
	}
	/**
	 * @return the updateGridList
	 */
	public List<Sc06VO> getUpdateGridList() {
		return updateGridList;
	}
	/**
	 * @param updateGridList the updateGridList to set
	 */
	public void setUpdateGridList(List<Sc06VO> updateGridList) {
		this.updateGridList = updateGridList;
	}
	/**
	 * @return the delGridList
	 */
	public List<Sc06VO> getDelGridList() {
		return delGridList;
	}
	/**
	 * @param delGridList the delGridList to set
	 */
	public void setDelGridList(List<Sc06VO> delGridList) {
		this.delGridList = delGridList;
	}
	/**
	 * @return the teamSe
	 */
	public String getTeamSe() {
		return teamSe;
	}
	/**
	 * @param teamSe the teamSe to set
	 */
	public void setTeamSe(String teamSe) {
		this.teamSe = teamSe;
	}
	/**
	 * @return the kndSe
	 */
	public String getKndSe() {
		return kndSe;
	}
	/**
	 * @param kndSe the kndSe to set
	 */
	public void setKndSe(String kndSe) {
		this.kndSe = kndSe;
	}
	/**
	 * @return the mrrqltSe
	 */
	public String getMrrqltSe() {
		return mrrqltSe;
	}
	/**
	 * @param mrrqltSe the mrrqltSe to set
	 */
	public void setMrrqltSe(String mrrqltSe) {
		this.mrrqltSe = mrrqltSe;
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
	 * @return the mimmValSe
	 */
	public String getMimmValSe() {
		return mimmValSe;
	}
	/**
	 * @param mimmValSe the mimmValSe to set
	 */
	public void setMimmValSe(String mimmValSe) {
		this.mimmValSe = mimmValSe;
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
}
