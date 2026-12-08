Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733018;
	b=F+IKLk7ENlgKY09Bsys7ayggj0YkE3wt5IQMJm8PWmwKrvtLSdkRbgotkOIgYPcvy1od
	 FrzmddB9DTSKt9sjn1NIXmtQzK8jEsOYn0okhiquFlcLFEiWte6L3KhV8muOLr/o8zlW6
	 G/KDEiaahsPNFA+6SZ+KliBJdxud+LfYtE3A3xz3+JYbTKvzeugachmGUVUQmn5ujPE+f
	 P3QDDw/FfA6rZIelm31oHgHmSZzPQWF9HfITsSAYgfpnuQ9h3bkY8Vm/nk2mC08wqjSK/
	 To/uDD93V/laXfvfmOnAbZ2L0u+DKoti6gpxloguiTv/v5YY8DB2VrqHt1WGZj+1+JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733018;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=W4qqBCSbPyiu2uA4aX2LW7xKM4k2LqUtR45VDGD/gyw=;
	b=WZ2JDoWcncS+4s+jnx/zxC0MDwS3hYYHc8YLSzR4bl8jK6RioPP9Ledj4Ru+aTxUu41S
	 bsP390pZ0Cwz/6lKGNoZN8EZVM939n+OubpX7ppuN9Ods5jUV+SPiBokSCrlgdukT3y74
	 j/rWxWVRvtJ7VN+9vBLSkbqk7AyQSY2BRCJOGtgMXxRStXGxAqZEkLHo0y0hNjhVST2Hw
	 S3AG0p/DevtiHjvZ8oVaIhawVOsAluKy9oTmQqGmRWCLOAKXBFJLsp8L2rmayahrEUXDU
	 IlMwWUo0ymmBYV56HP9LX/92Ku8JEpsJcSOAeMkw068ED4B5RmxWXlArpARNa42daew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QpaahNav;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD143606A680;
	Tue,  8 Dec 2026 12:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD143606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QpaahNav
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=W4
	qqBCSbPyiu2uA4aX2LW7xKM4k2LqUtR45VDGD/gyw=; b=QpaahNav1KxmR78Cn7
	2FGNxtbF0ozYXMmVc68WAPABcY1J0MK1Pkf5Jtdqvwkz6b7T3heJI4Ifb/GdKx+r
	LKZ7hNWiPKqIZs7RQeoiW+nS/wt1Kfd4dcQSyjlGnfZP/3PC0BeFZbplV28fgOyX
	+mrv81b0tTaQrGXso5mgmC6MY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3n9NL+BdrSIkPNA--.9056S2;
	Tue, 08 Dec 2026 20:30:04 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring: restore fixed files when pipe setup fails
Date: Tue,  8 Dec 2026 12:30:03 +0000
Message-Id: <20261208123003.2067942-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3n9NL+BdrSIkPNA--.9056S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Ar17Kr48WFWUGryrGr1UGFg_yoW7tw17pr
	4Yk345ta45KF47KFnxtayDXFyS93yfCrW5XFnrXr43Za13Xwn7KF4I9r1ruF1qqr4kC3ya
	ywnYg34rWw15Z3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UZjjkUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AzxAGsX+Ezq3wAA3Q

Hello,

When IORING_OP_PIPE targets two explicit fixed-file slots,
__io_fixed_fd_install() may replace the files already in those slots. If
copy_to_user() then fails, io_pipe_fixed() removes the new pipe endpoints
but does not restore the previous resource nodes. The request completes
with -EFAULT, and subsequent fixed-file operations on the replaced slots
fail with -EBADF.

This is reproducible by a single-threaded process. The lock is held across
the copy_to_user() call, so concurrent slot reuse is not needed. The
failure path also needs to restore the first slot if installation of the
second endpoint fails.

Keep references to the original resource nodes until the operation
commits. On failure, remove any installed pipe endpoints, restore replaced
nodes and the allocation hint, and drop references for nodes that were not
replaced. On success, drop the saved references so successful replacement
keeps its existing behavior.

Source version: Linux 7.4.0-rc5
The linked reproduction instructions pin the exact source commit.
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           qemu-system-x86_64 6.2.0

The unpatched kernel returned -EFAULT from IORING_OP_PIPE and then
-EBADF for fixed reads from both replaced slots. The free-slot control and
successful-replacement control passed. With this patch, the fixed-kernel
control rearmed the original eventfd and read value 3 from slot 0 and value
2 from slot 1 after the failed request. The free-slot control, successful
replacement control, and failed second-installation control also passed.
Both kernels were built from the same revision and configuration.

Console output (unpatched kernel):
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/unpatched-console-output.txt
Fixed-kernel control output:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/fixed-kernel-console-output.txt
Kernel config:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/kernel-config.txt
PoC:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/poc.c
Fixed-kernel control PoC:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/fixed-control-poc.c
Initramfs init:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/init
Initramfs builder:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/build-initramfs.sh
QEMU runner and full build instructions:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/README.txt
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/run-qemu.sh
Proposed patch:
https://gist.githubusercontent.com/shaos26/47e3f5c5ebd265f7ef7ef577abb762a1/raw/a1328ccaaa8734064440621283dcad4bec923498/patch.patch

Fixes: 53db8a71ecb4 ("io_uring: add support for IORING_OP_PIPE")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 io_uring/openclose.c | 37 +++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)

diff --git a/io_uring/openclose.c b/io_uring/openclose.c
index 29fe31f16a2b2..30fcb1a0ec9a7 100644
--- a/io_uring/openclose.c
+++ b/io_uring/openclose.c
@@ -348,8 +348,13 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 {
 	struct io_pipe *p = io_kiocb_to_cmd(req, struct io_pipe);
 	struct io_ring_ctx *ctx = req->ctx;
+	struct io_rsrc_data *data = &ctx->file_table.data;
+	struct io_rsrc_node *old_nodes[2] = {};
+	unsigned int old_slots[2] = {};
+	unsigned long alloc_hint;
 	bool alloc_slot;
 	int ret, fds[2] = { -1, -1 };
+	unsigned int i;
 	int slot = p->file_slot;
 
 	if (p->flags & O_CLOEXEC)
@@ -358,6 +363,17 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	alloc_slot = slot == IORING_FILE_INDEX_ALLOC;
 
 	io_ring_submit_lock(ctx, issue_flags);
+	alloc_hint = ctx->file_table.alloc_hint;
+
+	if (!alloc_slot && slot > 0) {
+		old_slots[0] = slot - 1;
+		old_slots[1] = slot;
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			old_nodes[i] = io_rsrc_node_lookup(data, old_slots[i]);
+			if (old_nodes[i])
+				old_nodes[i]->refs++;
+		}
+	}
 
 	ret = __io_fixed_fd_install(ctx, files[0], slot);
 	if (ret < 0)
@@ -383,16 +399,29 @@ static int io_pipe_fixed(struct io_kiocb *req, struct file **files,
 	 * they must still hold what was put there.
 	 */
 	if (!copy_to_user(p->fds, fds, sizeof(fds))) {
+		for (i = 0; i < ARRAY_SIZE(old_nodes); i++) {
+			if (old_nodes[i])
+				io_put_rsrc_node(ctx, old_nodes[i]);
+		}
 		io_ring_submit_unlock(ctx, issue_flags);
 		return 0;
 	}
 
 	ret = -EFAULT;
 err:
-	if (fds[0] != -1)
-		io_fixed_fd_remove(ctx, fds[0]);
-	if (fds[1] != -1)
-		io_fixed_fd_remove(ctx, fds[1]);
+	for (i = 0; i < ARRAY_SIZE(fds); i++) {
+		if (fds[i] != -1) {
+			io_fixed_fd_remove(ctx, fds[i]);
+			if (old_nodes[i]) {
+				ctx->file_table.data.nodes[old_slots[i]] = old_nodes[i];
+				io_file_bitmap_set(&ctx->file_table, old_slots[i]);
+				old_nodes[i] = NULL;
+			}
+		}
+		if (old_nodes[i])
+			io_put_rsrc_node(ctx, old_nodes[i]);
+	}
+	ctx->file_table.alloc_hint = alloc_hint;
 	io_ring_submit_unlock(ctx, issue_flags);
 	return ret;
 }
Thanks,
shaos

