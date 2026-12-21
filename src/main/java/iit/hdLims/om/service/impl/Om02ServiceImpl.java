package iit.hdLims.om.service.impl;

import java.util.List;

import iit.hdLims.om.dao.Om02DAO;
import iit.hdLims.om.service.Om02Service;
import iit.hdLims.om.vo.Om02SubVO;
import iit.hdLims.om.vo.Om02VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Om02ServiceImpl extends EgovAbstractServiceImpl implements Om02Service {
	@Autowired
	private Om02DAO om02DAO;

	@Override
	public Boolean chkOmOrdrInfo(EgovMap map) throws Exception {
		Boolean chk = false;
		if(om02DAO.chkOmOrdrInfo(map) > 0)
			chk = true;
		return chk;
	}

	@Override
	public int omOrdrInfoSave(EgovMap map) throws Exception {
		int value = 0;
		if(map.get("ordrIdx") != null && !"".equals(map.get("ordrIdx"))) {
			//update om ordr, om ordr info, om ordr fix
			value = om02DAO.updateOmOrdr(map);
			value = om02DAO.updateOmOrdrInfo(map);
			if(map.get("saveLst") != null)
				om02DAO.updateOmOrdrFix(map);
		} else {
			//insert om ordr, om ordr info, om ordr fix
			value = om02DAO.insertOmOrdr(map);
			value = om02DAO.insertOmOrdrInfo(map);
			if(map.get("saveLst") != null)
				om02DAO.insertOmOrdrFix(map);
		}
		value = 1;
		return value;
	}

	@Override
	public List<Om02VO> selectOmOrdrList(EgovMap map) throws Exception {
		return om02DAO.selectOmOrdrList(map);
	}

	@Override
	public EgovMap selectOmOrdrDetail(EgovMap map) throws Exception {
		return om02DAO.selectOmOrdrDetail(map);
	}

	@Override
	public List<Om02SubVO> selectOmOrdrFixList(EgovMap map) throws Exception {
		return om02DAO.selectOmOrdrFixList(map);
	}

	@Override
	public EgovMap chkStateOmOrdrInfo(EgovMap map) throws Exception {
		return om02DAO.chkStateOmOrdrInfo(map);
	}
}
