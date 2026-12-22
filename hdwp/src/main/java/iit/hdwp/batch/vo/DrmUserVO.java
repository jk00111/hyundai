package iit.hdwp.batch.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class DrmUserVO {

	private String userid;
	private String username;
	private String deptcode;
	private String positioncode;
	private String rolecode;
	private String usermail;
	private String officeTel;
	private String mobileTel;
	private Integer sortkey;
	/**
	 * @return the userid
	 */
	public String getUserid() {
		return userid;
	}
	/**
	 * @param userid the userid to set
	 */
	public void setUserid(String userid) {
		this.userid = userid;
	}
	/**
	 * @return the username
	 */
	public String getUsername() {
		return username;
	}
	/**
	 * @param username the username to set
	 */
	public void setUsername(String username) {
		this.username = username;
	}
	/**
	 * @return the deptcode
	 */
	public String getDeptcode() {
		return deptcode;
	}
	/**
	 * @param deptcode the deptcode to set
	 */
	public void setDeptcode(String deptcode) {
		this.deptcode = deptcode;
	}
	/**
	 * @return the positioncode
	 */
	public String getPositioncode() {
		return positioncode;
	}
	/**
	 * @param positioncode the positioncode to set
	 */
	public void setPositioncode(String positioncode) {
		this.positioncode = positioncode;
	}
	/**
	 * @return the rolecode
	 */
	public String getRolecode() {
		return rolecode;
	}
	/**
	 * @param rolecode the rolecode to set
	 */
	public void setRolecode(String rolecode) {
		this.rolecode = rolecode;
	}
	/**
	 * @return the usermail
	 */
	public String getUsermail() {
		return usermail;
	}
	/**
	 * @param usermail the usermail to set
	 */
	public void setUsermail(String usermail) {
		this.usermail = usermail;
	}
	/**
	 * @return the sortkey
	 */
	public Integer getSortkey() {
		return sortkey;
	}
	/**
	 * @param sortkey the sortkey to set
	 */
	public void setSortkey(Integer sortkey) {
		this.sortkey = sortkey;
	}
	/**
	 * @return the officeTel
	 */
	public String getOfficeTel() {
		return officeTel;
	}
	/**
	 * @param officeTel the officeTel to set
	 */
	public void setOfficeTel(String officeTel) {
		this.officeTel = officeTel;
	}
	/**
	 * @return the mobileTel
	 */
	public String getMobileTel() {
		return mobileTel;
	}
	/**
	 * @param mobileTel the mobileTel to set
	 */
	public void setMobileTel(String mobileTel) {
		this.mobileTel = mobileTel;
	}


}
