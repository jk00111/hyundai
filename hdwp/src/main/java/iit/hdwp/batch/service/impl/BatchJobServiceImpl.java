package iit.hdwp.batch.service.impl;

import iit.hdwp.batch.dao.BatchReadDAO;
import iit.hdwp.batch.dao.BatchWriteDAO;
import iit.hdwp.batch.service.BatchJobService;

import java.util.List;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class BatchJobServiceImpl extends EgovAbstractServiceImpl implements BatchJobService {

	private static final Logger LOGGER = LoggerFactory.getLogger(BatchJobServiceImpl.class);

	@Autowired
	private BatchReadDAO batchReadDAO;

	@Autowired
	private BatchWriteDAO batchWriteDAO;

	@Override
	public void drmDeptJob() throws Exception {
		EgovMap map = new EgovMap();
		List<EgovMap> list = batchReadDAO.selectListDrmDept(map);
		batchWriteDAO.saveDrmDept(list);
	}

	@Override
	public void drmPositionJob() throws Exception {
		EgovMap map = new EgovMap();
		List<EgovMap> list = batchReadDAO.selectDrmPosition(map);

		batchWriteDAO.saveDrmPosition(list);
		map = null;
		list = null;
		LOGGER.debug("직책 JOB End ");

	}

	@Override
	public void drmRoleJob() throws Exception {
		EgovMap map = new EgovMap();
		List<EgovMap> list = batchReadDAO.selectDrmRole(map);

		batchWriteDAO.saveDrmRole(list);
		map = null;
		list = null;
		LOGGER.debug("조직도 JOB End ");

	}

	@Override
	public void drmUserJob() throws Exception {
		EgovMap map = new EgovMap();
		batchWriteDAO.deleteDrmUser(map);

		List<EgovMap> list = batchReadDAO.selectDrmUser(map);

		batchWriteDAO.saveDrmUser(list);
		//map = null;
		list = null;
		LOGGER.debug("유저 JOB End ");

	}

	@Override
	public void drmUser2Job() throws Exception {
		EgovMap map = new EgovMap();
		batchWriteDAO.deleteDrmUser2(map);
		List<EgovMap> list = batchReadDAO.selectDrmUser2(map);

		batchWriteDAO.saveDrmUser2(list);
		map = null;
		list = null;

		LOGGER.debug("유저(겸직) JOB End ");
	}

	@Override
	public void updateSmUserJob() throws Exception {
		EgovMap map = new EgovMap();
		batchWriteDAO.updateSmUser(map);
	}

	@Override
	public void updateNotUseUserJob() throws Exception {
		EgovMap map = new EgovMap();
		batchWriteDAO.updateNotUseUserJob(map);
	}

    @Override
    public void deleteSubstUserByEndDate() {
        EgovMap map = new EgovMap();
        batchWriteDAO.deleteSubstUserByEndDate(map);
    }
}
