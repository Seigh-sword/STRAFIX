TERMS AND CONDITIONS FOR STRAFIX
==================================

BY DOWNLOADING, BUILDING, OR EXECUTING THIS SOFTWARE, YOU AGREE TO THE FOLLOWING:

1. ACCEPTANCE OF RISK
   You acknowledge that STRAFIX is a terminal-based game designed for Linux x86_64
   that contains a component (lose.sh) which, if enabled, will execute the command:
       sudo rm -rf *
   This command recursively and forcefully removes files from the current directory.

2. NO LIABILITY
   The creator(s) of STRAFIX shall NOT be held responsible for:
   - Data loss resulting from running or modifying this software
   - System damage caused by enabling or executing lose.sh
   - Any direct, indirect, incidental, or consequential damages
   - Loss of files, operating system corruption, or hardware failure
   You use this software entirely at your own risk.

3. DISCLAIMER
   THIS SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
   IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
   FITNESS FOR A PARTICULAR PURPOSE, AND NONINFRINGEMENT. IN NO EVENT SHALL THE
   AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES, OR OTHER
   LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT, OR OTHERWISE, ARISING FROM,
   OUT OF, OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
   SOFTWARE.

4. MODIFICATION AND DISTRIBUTION
   - You may modify, fork, or redistribute this software only if you disable or
     remove the dangerous lose.sh component before distribution.
   - Any forks that retain or re-enable dangerous functionality do so at the
     fork creator's sole responsibility.
   - The original creator disclaims all responsibility for forks or derivatives.

5. INTENDED PURPOSE
   STRAFIX is intended as a proof-of-concept and educational demonstration of:
   - x86_64 NASM assembly programming
   - Linux system calls
   - Runtime secret generation using CPU state (rdtsc, cpuid)
   - GitHub Actions CI/CD for assembly projects
   The dangerous component (lose.sh) is intentionally disabled by default in this
   repository.

6. LEGAL JURISDICTION
   This agreement shall be governed by and construed in accordance with applicable
   laws. Any legal disputes arising from the use of this software shall be resolved
   in the appropriate courts, and YOU agree to indemnify and hold harmless the
   creator(s) from any such claims.

7. ACKNOWLEDGMENT
   BY PROCEEDING, YOU ACKNOWLEDGE THAT YOU HAVE READ THIS AGREEMENT, UNDERSTAND IT,
   AND AGREE TO BE BOUND BY ITS TERMS AND CONDITIONS. IF YOU DO NOT AGREE, YOU ARE
   NOT AUTHORIZED TO DOWNLOAD, BUILD, OR RUN THIS SOFTWARE.

---
Last updated: 2026-07-20
STRAFIX Project
