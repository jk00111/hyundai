package iit.hdwp.cm.service.impl;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import iit.hdwp.cm.dao.Cm11DAO;
import iit.hdwp.cm.service.Cm11Service;
import iit.hdwp.cm.vo.Cm11VO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm11ServiceImpl extends EgovAbstractServiceImpl implements Cm11Service {

	private static final Logger LOGGER = LoggerFactory.getLogger(Cm11ServiceImpl.class);

	@Autowired
	private Cm11DAO cm11DAO;

	@Override
	public List<Cm11VO> selectUserLabList(EgovMap map) throws Exception {
		return cm11DAO.selectUserLabList(map);
	}

	@Override
	public List<Cm11VO> selectUserLabList211(EgovMap map) throws Exception {
		return cm11DAO.selectUserLabList211(map);
	}

	@Override
	public List<Cm11VO> selectApprGroupCombo(EgovMap map) throws Exception {
		return cm11DAO.selectApprGroupCombo(map);
	}

	@Override
	public int apprGroupSave(EgovMap map) throws Exception {
		return cm11DAO.apprGroupSave(map);
	}

	@Override
	public int apprGroupUserSave(EgovMap map) throws Exception {
		int value = 0;
		//삭제
		value = cm11DAO.deleteApprGroupUserList(map);
		//등록
		value = cm11DAO.insertApprGroupUserList(map);
		return value;
	}

	@Override
	public List<Cm11VO> selectApprGroupUserList(EgovMap map) throws Exception {
		return cm11DAO.selectApprGroupUserList(map);
	}

	@Override
	public List<Cm11VO> selectApprLineDtl(EgovMap map) throws Exception {
		return cm11DAO.selectApprLineDtl(map);
	}

	@Override
	public int apprGroupDelete(EgovMap map) throws Exception {
		//그룹에 속해있는 리스트 부터 삭제
		cm11DAO.deleteApprGroupUserList(map);
		return cm11DAO.apprGroupDelete(map);
	}

	@Override
	public int selectApprState(EgovMap map) throws Exception {
		return cm11DAO.selectApprState(map);
	}
}
