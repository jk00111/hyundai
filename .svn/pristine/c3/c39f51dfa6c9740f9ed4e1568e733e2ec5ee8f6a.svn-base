package iit.hdLims.om.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.vo.Om05VO;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class Om05DAO extends EgovAbstractMapper {

    public List<Om05VO> selectOmOrdrDetailLst(EgovMap map) throws Exception {
        return selectList("om05.selectOmOrdrDetailLst", map);
    }

    public List<Om05VO> selectOmOrdrReqDetailLst(EgovMap map) throws Exception {
        return selectList("om05.selectOmOrdrReqDetailLst", map);
    }

    public int updateOmOrdrReqCnfm(EgovMap map) throws Exception {
        return update("om05.updateOmOrdrReqCnfm", map);
    }

    public int updateOmOrdrInfoCnfm(EgovMap map) throws Exception {
        return update("om05.updateOmOrdrInfoCnfm", map);
    }

    public int updateOmOrdrOmsLink(EgovMap map) throws Exception {
        return update("om05.updateOmOrdrOmsLink", map);
    }

	/*
	public int rejectOmOrdrReqCnfm(EgovMap map) throws Exception {
		return update("om05.rejectOmOrdrReqCnfm", map);
	}
	*/
}
