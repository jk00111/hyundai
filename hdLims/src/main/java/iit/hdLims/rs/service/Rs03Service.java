package iit.hdLims.rs.service;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.rs.vo.Rs05VO;
import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import java.util.List;

public interface Rs03Service {

    public List<Rs05VO> selectRsStrinDiarCnfmList(EgovMap map) throws Exception;

    public int updateRs0301McnfmLst(EgovMap map) throws Exception;

    public Integer updateRs0301SkillId(Rs05VO vo);
}
