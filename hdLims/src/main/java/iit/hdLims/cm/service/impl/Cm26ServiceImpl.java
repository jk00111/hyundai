package iit.hdLims.cm.service.impl;

import java.util.List;

import iit.hdLims.cm.dao.Cm26DAO;
import iit.hdLims.cm.service.Cm26Service;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm26ServiceImpl extends EgovAbstractServiceImpl implements Cm26Service {

	private static final Logger log = LogManager.getLogger();

	@Autowired
	private Cm26DAO cm26DAO;

	@Override
	public int rdmsViewer(EgovMap egovMap) throws Exception {
		List<EgovMap> list = cm26DAO.selectRDMSViwer(egovMap);
		if (list != null && list.size() > 0) {
			String docIds = "";
			for (EgovMap m : list) {
				docIds += (String)m.get("binderitemvalueId") + "|";
			}
			docIds = docIds.substring(0, docIds.length() - 1);
			egovMap.put("docIds", docIds);
			cm26DAO.insertRDMSViewer(egovMap);
			return 1;
		}
		return 0;
	}


}
