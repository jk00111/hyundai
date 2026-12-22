package iit.hdwp.cm.dao;

import iit.hdwp.cm.vo.Cm07VO;
import iit.hdwp.cm.vo.CodeVO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Cm07DAO extends EgovAbstractMapper {

	public List<Cm07VO> selectOrganizationList(EgovMap map) throws Exception {
		return selectList("cm07.selectOrganizationList", map);
	}

	public List<Cm07VO> selectUserList(EgovMap map) throws Exception {
		return selectList("cm07.selectUserList", map);
	}

	public List<Cm07VO> selectSelUserList(EgovMap map) throws Exception {
		return selectList("cm07.selectSelUserList", map);
	}

	public List<Cm07VO> selectGroupCombo(EgovMap map) throws Exception {
		return selectList("cm07.selectGroupCombo", map);
	}

	public int alertGroupSave(EgovMap map) throws Exception {
		return insert("cm07.alertGroupSave", map);
	}

	public int alertGroupDtlDelete(EgovMap map) throws Exception {
		return delete("cm07.alertGroupDtlDelete", map);
	}

	public int alertGroupMstDelete(EgovMap map) throws Exception {
		return delete("cm07.alertGroupMstDelete", map);
	}

	public int alertGroupUserDelete(EgovMap map) throws Exception {
		return delete("cm07.alertGroupUserDelete", map);
	}

	public int alertGroupUserSave(EgovMap map) throws Exception {
		return insert("cm07.alertGroupUserSave", map);
	}

	public List<Cm07VO> selectGroupUserList(EgovMap map) throws Exception {
		return selectList("cm07.selectGroupUserList", map);
	}

	public List<Cm07VO> selectAlertInfoUserList(EgovMap map) throws Exception {
		return selectList("cm07.selectAlertInfoUserList", map);
	}
	public List<Cm07VO> selectCountAlertInfoUserList(EgovMap map) throws Exception {
		return selectList("cm07.selectCountAlertInfoUserList", map);
	}
	public Object alertInfoSave(EgovMap map) throws Exception {
		//알람 저장
		EgovMap alertMap = CommonUtil.voToEgovMap(map.get("cm07VO"));
		int value = 0;
		//삭제후..nodate인 경우에도 선택을 하지 않은거니까 삭제를 하긴해야 함...
		if(alertMap.get("alertId") != null && !"".equals(alertMap.get("alertId"))) {
			if(!"noData".equals(alertMap.get("saveType"))) {
				value = alertInfoinsert1(alertMap);
			}
		} else {
			if(!"noData".equals(alertMap.get("saveType")))
				value = alertInfoinsert2(alertMap);
		}

		return alertMap.get("alertId");
	}

	public int alertInfoinsert1(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("alertCl") != null && "C".equals(map.get("alertCl")))
			value = insert("cm07.alertCntInfoSave1", map);
		else
			value = insert("cm07.alertInfoSave1", map);
		return value;
	}

	public int alertInfoinsert2(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("alertCl") != null && "C".equals(map.get("alertCl")))
			value = insert("cm07.alertCntInfoSave2", map);
		else
			value = insert("cm07.alertInfoSave2", map);
		return value;
	}

	public int alertInfoDelete(EgovMap map) throws Exception {
		//삭제 안하고 confm_dt update → 카운터는 까지도록
		int value = 0;
		if(map.get("alertCl") != null && "C".equals(map.get("alertCl")))
			value = delete("cm07.alertCntInfoConfmDtUpdate", map);
		else
			value = delete("cm07.alertInfoConfmDtAllUpdate", map);
		return value;
	}

	public int alertInfoAllDelete(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("alertId") == null || "".equals(map.get("alertId")))
			return value;
		return alertInfoDelete(map);
	}

	public int alertCntInfoConfmDtUpdate(EgovMap map) throws Exception {
		int value = 0;
		System.err.println("cccccccccccccccccccccccccccccccccccccccccccccccccc");
		System.err.println(map.get("alertId"));
		System.err.println(map.get("alertId"));
		if(map.get("alertId") != null && !"".equals(map.get("alertId"))){
			System.err.println("ddddddddddddddddddddddcccccccccccccccc");
			value = update("cm07.alertCntInfoConfmDtUpdate", map);
		}

		return value;
	}

	public void alertInfoConfmDtUpdate(EgovMap map) throws Exception {
		System.err.println("cccccccccccccccccccccccccccccccccccccccccccccccddddddddddccc");
		update("cm07.alertInfoConfmDtUpdate", map);
	}

	public String alertCntInfoAllLabSave(EgovMap map) throws Exception {
		// 연구소 전체 카운트 알람
		insert("cm07.alertCntInfoAllLabSave", map);
		String value = "";
		if(map.get("alertId") != null)
			value = map.get("alertId").toString();
		return value;
	}

	public int alertDeptGroupSave(EgovMap map) throws Exception {
		return insert("cm07.alertDeptGroupSave", map);
	}

	public List<CodeVO> selectDeptMstCombo(EgovMap map) throws Exception {
		return selectList("cm07.selectDeptMstCombo", map);
	}

	public List<CodeVO> selectDeptMstDtlLst(EgovMap map) throws Exception {
		return selectList("cm07.selectDeptMstDtlLst", map);
	}

	public int deleteAlertDeptGroup(EgovMap map) throws Exception {
		return delete("cm07.deleteAlertDeptGroup", map);
	}

	public List<CodeVO> selectParentDeptCombo(EgovMap map) throws Exception {
		return selectList("cm07.selectParentDeptCombo", map);
	}
}
