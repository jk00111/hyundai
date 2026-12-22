package iit.hdwp.sc.service.impl;

import java.util.List;

import iit.hdwp.sc.dao.Sc06DAO;
import iit.hdwp.sc.service.Sc06Service;
import iit.hdwp.sc.vo.Sc06VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sc06ServiceImpl extends EgovAbstractServiceImpl implements Sc06Service {

	@Autowired
	private Sc06DAO sc06DAO;

	@Override
	public List<Sc06VO> selectAtpSpecList(EgovMap map) throws Exception {
		return sc06DAO.selectAtpSpecList(map);
	}

	@Override
	public int sc0601CSave(EgovMap map) throws Exception {
		int value = 0;

		if(map.get("delGridList") != null)
			value = sc06DAO.deleteScAtpSpec(map);
		if(map.get("addGridList") != null)
			value = sc06DAO.insertScAtpSpec(map);
		if(map.get("updateGridList") != null) {
			//삭제 후 insert --> update처리
			map.put("delGridList", map.get("updateGridList"));
			value = sc06DAO.deleteScAtpSpec(map);
			map.put("addGridList", map.get("updateGridList"));
			value = sc06DAO.insertScAtpSpec(map);
		}
		return value;
	}

}
