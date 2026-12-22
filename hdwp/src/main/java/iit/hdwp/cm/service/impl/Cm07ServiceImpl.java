package iit.hdwp.cm.service.impl;

import java.util.ArrayList;
import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.cm.service.Cm07Service;
import iit.hdwp.cm.vo.Cm07VO;
import iit.hdwp.cm.vo.CodeVO;

@Service
public class Cm07ServiceImpl extends EgovAbstractServiceImpl implements Cm07Service {
	private static final Logger LOGGER = LoggerFactory.getLogger(Cm07ServiceImpl.class);

	@Autowired
	private Cm07DAO cm07DAO;

	@Override
	public List<Cm07VO> selectOrganizationList(EgovMap map) throws Exception {
		return cm07DAO.selectOrganizationList(map);
    }

	@Override
	public List<Cm07VO> selectUserList(EgovMap map) throws Exception {
		return cm07DAO.selectUserList(map);
	}

	@Override
	public List<Cm07VO> selectSelUserList(EgovMap map) throws Exception {
		return cm07DAO.selectSelUserList(map);
	}

	@Override
	public List<Cm07VO> selectGroupCombo(EgovMap map) throws Exception {
		return cm07DAO.selectGroupCombo(map);
	}

	@Override
	public int alertGroupSave(EgovMap map) throws Exception {
		return cm07DAO.alertGroupSave(map);
	}

	@Override
	public int alertGroupDelete(EgovMap map) throws Exception {
		int result = 0;
		//하위 테이블부터 삭제 CM_ALERT_DTL
		result = cm07DAO.alertGroupDtlDelete(map);
		//상위 테이블 삭제 CM_ALERT_MST
		result = cm07DAO.alertGroupMstDelete(map);
		return result;
	}

	@Override
	public int alertGroupUserSave(EgovMap map) throws Exception {
		int result = 0;
		//기존 그룹 사원정보 삭제 후 저장
		result = cm07DAO.alertGroupUserDelete(map);
		result = cm07DAO.alertGroupUserSave(map);
		return result;
	}

	@Override
	public List<Cm07VO> selectGroupUserList(EgovMap map) throws Exception {
		return cm07DAO.selectGroupUserList(map);
	}

	@Override
	public List<Cm07VO> selectAlertInfoUserList(EgovMap map) throws Exception {
		List<Cm07VO> list = new ArrayList<Cm07VO>();
		if(map.get("alertCl") != null && "C".equals(map.get("alertCl")))
			list = cm07DAO.selectCountAlertInfoUserList(map);
		else
			list = cm07DAO.selectAlertInfoUserList(map);
		return list;
	}

	@Override
	public void alertInfoConfmDtUpdate(EgovMap map) throws Exception {
		cm07DAO.alertInfoConfmDtUpdate(map);
	}

	@Override
	public int alertDeptGroupSave(EgovMap map) throws Exception {
		int value = 0;
		value = cm07DAO.alertDeptGroupSave(map);
		value = 1;
		return value;
	}

	@Override
	public List<CodeVO> selectDeptMstCombo(EgovMap map) throws Exception {
		return cm07DAO.selectDeptMstCombo(map);
	}

	@Override
	public List<CodeVO> selectDeptMstDtlLst(EgovMap map) throws Exception {
		return cm07DAO.selectDeptMstDtlLst(map);
	}

	@Override
	public int deleteAlertDeptGroup(EgovMap map) throws Exception {
		int value = 0;
		value = cm07DAO.deleteAlertDeptGroup(map);
		value = 1;
		return value;
	}

	@Override
	public List<CodeVO> selectParentDeptCombo(EgovMap map) throws Exception {
		return cm07DAO.selectParentDeptCombo(map);
	}
}
