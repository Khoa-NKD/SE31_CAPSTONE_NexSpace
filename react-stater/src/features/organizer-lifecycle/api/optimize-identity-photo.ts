/** Preserve source pixels: lossy re-encoding can turn MRZ fillers into letters or remove name accents. */
export async function optimizeIdentityPhoto(file: File): Promise<File> {
  // Keep the upload pipeline's asynchronous interface; format/size/resolution validation remains on the server.
  return file;
}
