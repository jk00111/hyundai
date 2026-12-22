package iit.hdwp.sc.service.impl;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.sc.dao.Sc08DAO;
import iit.hdwp.sc.service.Sc08Service;
import iit.hdwp.sc.vo.Sc08VO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class Sc08ServiceImpl extends EgovAbstractServiceImpl implements Sc08Service {

	@Autowired
	private Sc08DAO sc08DAO;

	@Override
	public Sc08VO selectSc0801IDetail(EgovMap map) throws Exception {
		return sc08DAO.selectSc0801IDetail(map);
	}

	@Override
	public List<Sc08VO> selectPpmMsrList(EgovMap map) throws Exception {
		return sc08DAO.selectPpmMsrList(map);
	}

	@Override
	public List<Sc08VO> selectSc0801IDetailList(EgovMap map) throws Exception {
		return sc08DAO.selectSc0801IDetailList(map);
	}


	@Override
	public int sc0801ISave(EgovMap map) throws Exception {
		if(map.get("saveType") != null && map.get("saveType").equals("noData")) {
			//msr delete / dtl delete
			if(map.get("ppmMsrIdx") != null && !"".equals(map.get("ppmMsrIdx"))) {
				sc08DAO.deleteScPpmMsrDtlAll(map);
				sc08DAO.deleteScPpmMsr(map);
				//return줄 값은 null
				map.put("ppmMsrIdx", 0);
			}
		} else {
			//MSR저장
			if(map.get("ppmMsrIdx") == null || "".equals(map.get("ppmMsrIdx")))
				sc08DAO.insertScPpmMsr(map);

			if(map.get("delGridList") != null)
				sc08DAO.deleteScPpmMsrDtl(map);
			if(map.get("addGridList") != null)
				sc08DAO.insertScPpmMsrDtl(map);
			if(map.get("updateGridList") != null)
				sc08DAO.updateScPpmMsrDtl(map);
		}
		return Integer.parseInt(map.get("ppmMsrIdx").toString());
	}

	@Override
	public boolean sc0801ICheckSave(EgovMap map) throws Exception {
		boolean value = true;
		List<Sc08VO> list = sc08DAO.sc0801ICheckSave(map);
		if(list != null && list.size() > 0)
			value = false;
		return value;
	}
}
