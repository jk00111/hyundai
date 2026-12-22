package iit.hdLims.rs.controller;

import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.rs.service.Rs03Service;
import iit.hdLims.rs.vo.Rs05VO;
import iit.hdLims.util.CommonUtil;
import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

@Controller
public class Rs03Controller {

    private static final Logger log = LogManager.getLogger();

    @Autowired
    private Rs03Service service;

    /**
     * 분석일지 결재 화면 이동
     *
     * @return "/rs/rs0601M"
     * @throws Exception
     */
    @RequestMapping("rs/rs0301M.lims")
    public String rs0301M(Model model, Rs05VO rs05VO) throws Exception {
        model.addAttribute("rs05VO", rs05VO);
        return "/rs/rs0301M";
    }

    /**
     * 분석일지 결재 조회
     *
     * @return List<Rs05VO>
     * @throws Exception
     */
    @RequestMapping("rs/selectRsStrinDiarCnfmList.lims")
    @ResponseBody
    public List<Rs05VO> selectRsStrinDiarCnfmList(Model model, Rs05VO rs05VO) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(rs05VO);
        return service.selectRsStrinDiarCnfmList(map);
    }

    /**
     * 분석일지 결재
     *
     * @return int
     * @throws Exception
     */
    @RequestMapping(value = "rs/updateRs0301McnfmLst.lims", method = RequestMethod.POST)
    @ResponseBody
    public int updateRs0301McnfmLst(Model model, @RequestBody Rs05VO vo) throws Exception {
        EgovMap map = CommonUtil.voToEgovMap(vo);
        return service.updateRs0301McnfmLst(map);
    }

    @RequestMapping(value = "rs/updateRs0301SkillId.lims", method = RequestMethod.POST)
    @ResponseBody
    public int updateRs0301SkillId(@RequestBody Rs05VO vo) {
        return service.updateRs0301SkillId(vo);
    }
}
