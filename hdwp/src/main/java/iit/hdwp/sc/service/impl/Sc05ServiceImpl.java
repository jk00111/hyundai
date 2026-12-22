package iit.hdwp.sc.service.impl;

import java.util.List;

import iit.hdwp.sc.dao.Sc05DAO;
import iit.hdwp.sc.service.Sc05Service;
import iit.hdwp.sc.vo.Sc05VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Sc05ServiceImpl extends EgovAbstractServiceImpl implements Sc05Service {

	@Autowired
	private Sc05DAO sc05DAO;

	@Override
	public Sc05VO selectSc0501IDetail(EgovMap map) throws Exception {
		return sc05DAO.selectSc0501IDetail(map);
	}

	@Override
	public List<Sc05VO> selectAtpMsrList(EgovMap map) throws Exception {
		return sc05DAO.selectAtpMsrList(map);
	}

	@Override
	public List<Sc05VO> selectSc0501IDetailList(EgovMap map) throws Exception {
		return sc05DAO.selectSc0501IDetailList(map);
	}

	@Override
	public Sc05VO selectSpecVal(EgovMap map) throws Exception {
		return sc05DAO.selectSpecVal(map);
	}

	@Override
	public int sc0501ISave(EgovMap map) throws Exception {
		if(map.get("saveType") != null && map.get("saveType").equals("noData")) {
			//msr delete / dtl delete
			if(map.get("atpMsrIdx") != null && !"".equals(map.get("atpMsrIdx"))) {
				sc05DAO.deleteScAtpMsrDtlAll(map);
				sc05DAO.deleteScAtpMsr(map);
				//return줄 값은 null
				map.put("atpMsrIdx", 0);
			}
		} else {
			//MSR저장
			if(map.get("atpMsrIdx") == null || "".equals(map.get("atpMsrIdx")))
				sc05DAO.insertScAtpMsr(map);

			if(map.get("delGridList") != null)
				sc05DAO.deleteScAtpMsrDtl(map);
			if(map.get("addGridList") != null)
				sc05DAO.insertScAtpMsrDtl(map);
			if(map.get("updateGridList") != null)
				sc05DAO.updateScAtpMsrDtl(map);
		}
		return Integer.parseInt(map.get("atpMsrIdx").toString());
	}

	@Override
	public boolean sc0501ICheckSave(EgovMap map) throws Exception {
		boolean value = true;
		List<Sc05VO> list = sc05DAO.sc0501ICheckSave(map);
		if(list != null && list.size() > 0)
			value = false;
		return value;
	}
}
